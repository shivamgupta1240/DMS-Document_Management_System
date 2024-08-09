import 'dart:async';

import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:otp_pin_field/otp_pin_field.dart';

class VerifyOtpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => VerifyOtpController(),
    );
  }
}

class VerifyOtpController extends BaseController {
  final Repository repository = Get.find(tag: (Repository).toString());
  var isLoading = false.obs;
  final otpPinFieldController = GlobalKey<OtpPinFieldState>();
  Timer? _timer;
  Duration counter = Duration(minutes: 3);

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  void startTimer() {
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(
      oneSec,
      (Timer timer) {
        if (counter.inSeconds == 0) {
          timer.cancel();
          update();
        } else {
          counter = counter - Duration(seconds: 1);
          update();
        }
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  checkValidation() {
    if (otpPinFieldController.currentState?.controller.text.trim().isEmpty == true) {
      showErrorSnackBar("Please enter OTP");
    } else if (otpPinFieldController.currentState!.controller.text.trim().length < 6) {
      showErrorSnackBar("Please enter valid OTP");
    } else {
      // success verifyOtp api
      FocusManager.instance.primaryFocus?.unfocus();
      Get.offAllNamed(RouterName.main);
    }
  }
}
