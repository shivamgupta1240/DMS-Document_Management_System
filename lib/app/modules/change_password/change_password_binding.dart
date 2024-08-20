import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:document_management_system/app/network/exceptions/base_exception.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
  TextEditingController oldPasswordController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  FocusNode oldPasswordFocusNode = FocusNode();
  FocusNode newPasswordFocusNode = FocusNode();
  FocusNode confirmPasswordFocusNode = FocusNode();
  // bool isOldPasswordSelected = false;
  // bool isNewPasswordSelected = false;
  // bool isConfirmPasswordSelected = false;

  Future<void> changePasswordApi() async {
    isLoading.value = true;
    var data = {};
    data['oldPassword'] = oldPasswordController.text.trim();
    data['newPassword'] = newPasswordController.text.trim();
    data['confirmPassword'] = confirmPasswordController.text.trim();

    try {
      var response = await repository.changePasswordAPI(data);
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
      FocusManager.instance.primaryFocus?.unfocus();
      changePasswordApi();
    }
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
}
