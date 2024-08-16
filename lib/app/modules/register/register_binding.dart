import 'dart:convert';

import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/data/local/secure_storage/secure_storage.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:document_management_system/app/network/exceptions/base_exception.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class RegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => RegisterController(),
    );
  }
}

class RegisterController extends BaseController {
  final Repository repository = Get.find(tag: (Repository).toString());
  var isLoading = false.obs;
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  bool isPasswordVisible = true;
  bool isConfirmPasswordVisible = true;

  @override
  void onInit() {
    super.onInit();
  }

  bool isEmail(String email) {
    final bool emailValid = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email);
    return emailValid;
  }

  Future<void> registerApi() async {
    isLoading.value = true;
    var data = {};
    data["email"] = emailController.text.trim();
    data["phone"] = phoneController.text.trim();
    data["password"] = passwordController.text.trim();
    data["confirm_password"] = confirmPasswordController.text.trim();

    try {
      var response = await repository.registerAPI(data);
      isLoading.value = false;
      if (response.success == true) {
        await SecureStorage.writeSecureData(key: AppValues.API_TOKEN, value: response.data?.bearerToken ?? "");
        await SecureStorage.writeSecureData(key: AppValues.USER_DATA, value: jsonEncode(response.data));
        await SecureStorage.writeSecureData(key: AppValues.USER_ID, value: jsonEncode(response.data?.id.toString()));
        await Get.toNamed(RouterName.verifyOtp);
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
    if (emailController.text.trim().isEmpty) {
      showErrorSnackBar("Please enter Email ID");
    } else if (isEmail(emailController.text.trim()) == false) {
      showErrorSnackBar("Please enter valid Email ID");
    } else if (phoneController.text.trim().isEmpty) {
      showErrorSnackBar("Please enter phone");
    } else if (passwordController.text.trim().isEmpty) {
      showErrorSnackBar("Please enter password");
    } else if (confirmPasswordController.text.trim().isEmpty) {
      showErrorSnackBar("Please enter confirm password");
    } else if (passwordController.text.trim() != confirmPasswordController.text.trim()) {
      showErrorSnackBar("Password and confirm password should be same");
    } else {
      //success register api
      FocusManager.instance.primaryFocus?.unfocus();
      // registerApi();
      Get.toNamed(RouterName.verifyOtp);
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}
