import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:otp_pin_field/otp_pin_field.dart';

class ChangePasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => ChangePasswordController(),
    );
  }
}

class ChangePasswordController extends BaseController {
  final Repository repository = Get.find(tag: (Repository).toString());
  var isLoading = false.obs;
  List<String> fileList = ["All", "Images", "Word", "Excel", "PDF", "Video", "Audio"];
  String selectedFile = "All";
  TextEditingController oldPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  FocusNode oldPasswordFocusNode = FocusNode();
  FocusNode newPasswordFocusNode = FocusNode();
  FocusNode confirmPasswordFocusNode = FocusNode();
  bool isOldPasswordSelected = false;
  bool isNewPasswordSelected = false;
  bool isConfirmPasswordSelected = false;

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void dispose() {
    super.dispose();
    oldPasswordController.dispose();
    oldPasswordFocusNode.dispose();
    newPasswordController.dispose();
    newPasswordFocusNode.dispose();
    confirmPasswordController.dispose();
    confirmPasswordFocusNode.dispose();
  }

  checkValidation() {
    if (oldPasswordController.text.trim().isEmpty) {
      showErrorSnackBar("Please enter old password");
    } else if (newPasswordController.text.trim().isEmpty) {
      showErrorSnackBar("Please enter new password");
    } else if (confirmPasswordController.text.trim().isEmpty) {
      showErrorSnackBar("Please enter confirm password");
    } else if (newPasswordController.text.trim() != confirmPasswordController.text.trim()) {
      showErrorSnackBar("New password and confirm password does not match");
    } else {
      // Change Password API
    }
  }
}
