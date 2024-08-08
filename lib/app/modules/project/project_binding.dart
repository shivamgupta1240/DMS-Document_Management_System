import 'dart:ui';

import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:otp_pin_field/otp_pin_field.dart';

class ProjectBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => ProjectController(),
    );
  }
}

class ProjectController extends BaseController {
  final Repository repository = Get.find(tag: (Repository).toString());
  var isLoading = false.obs;
  final otpPinFieldController = GlobalKey<OtpPinFieldState>();

  final List<Color> primaryColors = [
    AppColors.newColor3,
    AppColors.newColor4,
    AppColors.newColor5,
    AppColors.newColor6,
    AppColors.newColor7,
    AppColors.newColor8,
  ];

  final List<Color> secondaryColors = [
    AppColors.newColor17,
    AppColors.newColor18,
    AppColors.newColor19,
    AppColors.newColor20,
    AppColors.newColor21,
    AppColors.newColor22,
  ];

  final List<Color> ternaryColors = [
    AppColors.newColor25,
    AppColors.newColor26,
    AppColors.newColor27,
    AppColors.newColor28,
    AppColors.newColor29,
    AppColors.newColor30,
  ];

  @override
  void onInit() {
    super.onInit();
  }

  checkValidation() {
    if (otpPinFieldController.currentState?.controller.text.trim().isEmpty == true) {
      showErrorSnackBar("Please enter OTP");
    } else if (otpPinFieldController.currentState!.controller.text.trim().length < 6) {
      showErrorSnackBar("Please enter valid OTP");
    } else {
      // success verifyOtp api
    }
  }
}
