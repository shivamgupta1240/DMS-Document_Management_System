import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:otp_pin_field/otp_pin_field.dart';

class FileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
          () => FileController(),
    );
  }
}

class FileController extends BaseController {
  final Repository repository = Get.find(tag: (Repository).toString());
  var isLoading = false.obs;
  final otpPinFieldController = GlobalKey<OtpPinFieldState>();

  @override
  void onInit() {
    super.onInit();
  }

  checkValidation() {
    if (otpPinFieldController.currentState?.controller.text.trim().isEmpty ==
        true) {
      showErrorSnackBar("Please enter OTP");
    } else if (otpPinFieldController.currentState!.controller.text
        .trim()
        .length <
        6) {
      showErrorSnackBar("Please enter valid OTP");
    } else {
      // success verifyOtp api
    }
  }
}
