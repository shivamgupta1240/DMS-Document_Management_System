import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/widget/custom_submit_button.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/modules/verify_otp/verify_otp_binding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:otp_pin_field/otp_pin_field.dart';

class VerifyOtpScreen extends BaseView<VerifyOtpController> {
  @override
  Widget vBuilder(BuildContext context, controller) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          SafeArea(
              child: Stack(
            children: [
              SizedBox(
                height: Get.height,
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Image.network(
                    "https://www.californiabeat.org/wp-content/uploads/2019/07/secure-1024x682.jpg",
                    fit: BoxFit.cover,
                    height: Get.height * 0.5,
                    width: Get.width,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  color: AppColors.white,
                  padding: EdgeInsets.symmetric(horizontal: 0.r),
                  width: Get.width,
                  height: Get.height * 0.6,
                  child: Column(
                    children: [
                      SizedBox(
                        height: 40.r,
                      ),
                      Text(
                        "Verification Code",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 24.r,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        height: 30.r,
                      ),
                      OtpPinField(
                        key: controller.otpPinFieldController,
                        autoFillEnable: false,
                        textInputAction: TextInputAction.done,
                        onSubmit: (text) {
                          debugPrint('Entered pin is $text');
                        },
                        onChange: (text) {
                          debugPrint('Enter on change pin is $text');
                        },
                        otpPinFieldStyle: OtpPinFieldStyle(
                          fieldBorderWidth: 2.r,
                          defaultFieldBorderColor:
                              Colors.black.withOpacity(0.3),
                          activeFieldBorderColor: Colors.black,
                        ),
                        maxLength: 6,
                        showCursor: true,
                        cursorColor: Colors.black,
                        showCustomKeyboard: false,
                        cursorWidth: 2.r,
                        mainAxisAlignment: MainAxisAlignment.center,
                        otpPinFieldDecoration:
                            OtpPinFieldDecoration.defaultPinBoxDecoration,
                      ),
                      SizedBox(
                        height: 40.r,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 40.r),
                        child: CustomSubmitButton(
                          title: "Submit",
                          onTap: () {
                            controller.checkValidation();
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          )),
          Obx(() => controller.isLoading.value
              ? const LoaderWidget()
              : const SizedBox.shrink())
        ],
      ),
    );
  }
}
