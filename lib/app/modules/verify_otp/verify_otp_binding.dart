import 'dart:async';
import 'dart:convert';
import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/data/local/secure_storage/secure_storage.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:document_management_system/app/network/exceptions/base_exception.dart';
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
  Duration counter = const Duration(minutes: 3);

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
          counter = counter - const Duration(seconds: 1);
          update();
        }
      },
    );
  }

  Future<void> verifyOtpApi() async {
    isLoading.value = true;
    var data = {};
    data["otp"] = otpPinFieldController.currentState!.controller.text.trim();

    try {
      var response = await repository.verifyOtpAPI(data);
      isLoading.value = false;
      if (response.success == true) {
        await SecureStorage.writeSecureData(key: AppValues.API_TOKEN, value: response.data?.bearerToken ?? "");
        await SecureStorage.writeSecureData(key: AppValues.USER_DATA, value: jsonEncode(response.data));
        await SecureStorage.writeSecureData(key: AppValues.USER_ID, value: jsonEncode(response.data?.id.toString()));
        await Get.offAllNamed(RouterName.main);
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
    if (otpPinFieldController.currentState?.controller.text.trim().isEmpty == true) {
      showErrorSnackBar("Please enter OTP");
    } else if (otpPinFieldController.currentState!.controller.text.trim().length < 6) {
      showErrorSnackBar("Please enter valid OTP");
    } else {
      // success verifyOtp api
      FocusManager.instance.primaryFocus?.unfocus();
      // verifyOtpApi();
      Get.offAllNamed(RouterName.main);
    }
  }

  @override
  void dispose() {
    super.dispose();
    _timer?.cancel();
    otpPinFieldController.currentState?.controller.dispose();
  }
}
