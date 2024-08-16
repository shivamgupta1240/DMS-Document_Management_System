import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:document_management_system/app/network/exceptions/base_exception.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => EditProfileController(),
    );
  }
}

class EditProfileController extends BaseController {
  final Repository repository = Get.find(tag: (Repository).toString());
  var isLoading = false.obs;
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  FocusNode nameFocusNode = FocusNode();
  FocusNode emailFocusNode = FocusNode();
  FocusNode passwordFocusNode = FocusNode();
  FocusNode mobileFocusNode = FocusNode();
  bool isNameSelected = false;
  bool isEmailSelected = false;
  bool isPasswordSelected = false;
  bool isMobileSelected = false;
  bool isEmail(String email) {
    final bool emailValid = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email);
    return emailValid;
  }

  Future<void> editProfileApi() async {
    isLoading.value = true;
    var data = {};
    data["name"] = nameController.text.trim();
    data["email"] = emailController.text.trim();
    data["password"] = passwordController.text.trim();
    data["mobile"] = mobileController.text.trim();

    try {
      var response = await repository.editProfileAPI(data);
      isLoading.value = false;
      if (response.success == true) {
        update();
      } else {
        showErrorSnackBar(response.message ?? AppValues.DEFAULT_ERROR_MESSAGE);
      }
    } catch (e, s) {
      isLoading.value = false;
      if (e is BaseException) {
        showErrorSnackBar(e.message ?? AppValues.DEFAULT_ERROR_MESSAGE);
      } else {
        showErrorSnackBar(AppValues.DEFAULT_ERROR_MESSAGE);
      }
    }
  }

  checkValidation() {
    if (nameController.text.trim().isEmpty) {
      showErrorSnackBar("Please enter name");
    } else if (emailController.text.trim().isEmpty) {
      showErrorSnackBar("Please enter email");
    } else if (isEmail(emailController.text.trim()) == false) {
      showErrorSnackBar("Please enter valid email");
    } else if (passwordController.text.trim().isEmpty) {
      showErrorSnackBar("Please enter password");
    } else if (mobileController.text.trim().isEmpty) {
      showErrorSnackBar("Please enter mobile number");
    } else {
      // EditProfile API
      FocusManager.instance.primaryFocus?.unfocus();
      editProfileApi();
    }
  }

  @override
  void dispose() {
    super.dispose();
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    mobileController.dispose();
    nameFocusNode.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    mobileFocusNode.dispose();
  }
}
