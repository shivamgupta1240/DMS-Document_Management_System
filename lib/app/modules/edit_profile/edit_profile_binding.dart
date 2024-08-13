import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:otp_pin_field/otp_pin_field.dart';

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
  List<String> fileList = ["All", "Images", "Word", "Excel", "PDF", "Video", "Audio"];
  String selectedFile = "All";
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

  @override
  void onInit() {
    super.onInit();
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

  checkValidation() {
    if (nameController.text.trim().isEmpty) {
      showErrorSnackBar("Please Enter Name");
    } else if (emailController.text.trim().isEmpty) {
      showErrorSnackBar("Please Enter Email");
    } else if (passwordController.text.trim().isEmpty) {
      showErrorSnackBar("Please Enter Password");
    } else if (mobileController.text.trim().isEmpty) {
      showErrorSnackBar("Please Enter Mobile");
    } else {
      // EditProfile API
    }
  }
}
