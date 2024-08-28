import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/core/widget/custom_submit_button.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/modules/verify_otp/verify_otp_binding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:otp_pin_field/otp_pin_field.dart';

// ignore: use_key_in_widget_constructors
class VerifyOtpScreen extends BaseView<VerifyOtpController> {
  @override
  Widget vBuilder(BuildContext context, controller) {
    return Scaffold(
      backgroundColor: AppColors.newColor0,
      body: Stack(
        children: [
          SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: SizedBox(
              height: Get.height * 0.87,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 34.r),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "OTP",
                          style: nexaTBold.copyWith(
                            fontSize: 46.sp,
                            color: AppColors.newColor2,
                          ),
                        ),
                        Text(
                          "Verification",
                          style: nexaTBold.copyWith(
                            fontSize: 46.sp,
                            color: AppColors.newColor1,
                          ),
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        Text(
                          "Enter the code from the sms we sent to",
                          style: nexaTRegular.copyWith(
                            fontSize: 14.3.sp,
                            color: AppColors.newColor40,
                          ),
                        ),
                        Text(
                          "+919544515451",
                          style: nexaTRegular.copyWith(
                            fontSize: 14.3.sp,
                            color: AppColors.newColor2,
                          ),
                        ),
                        SizedBox(
                          height: 26.h,
                        ),
                        Center(
                          child: Text(
                            "${controller.counter.inMinutes.toString().padLeft(2, '0')}:${controller.counter.inSeconds.remainder(60).toString().padLeft(2, '0')}",
                            // "02:32",
                            style: nexaTRegular.copyWith(
                              fontSize: 16.sp,
                              color: AppColors.newColor2,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 34.h,
                        ),
                      ],
                    ),
                  ),
                  OtpPinField(
                    key: controller.otpPinFieldController,
                    autoFillEnable: false,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.done,
                    onSubmit: (text) {
                      debugPrint('Entered pin is $text');
                    },
                    onChange: (text) {
                      debugPrint('Enter on change pin is $text');
                    },
                    otpPinFieldStyle: OtpPinFieldStyle(
                        fieldBorderWidth: 2.r,
                        defaultFieldBorderColor: AppColors.newColor41,
                        activeFieldBorderColor: AppColors.newColor2,
                        textStyle: nexaTRegular.copyWith(
                          fontSize: 18.sp,
                          color: AppColors.newColor42,
                        )),
                    maxLength: 6,
                    showCursor: true,
                    cursorColor: AppColors.newColor2,
                    showCustomKeyboard: false,
                    cursorWidth: 2.r,
                    mainAxisAlignment: MainAxisAlignment.center,
                    otpPinFieldDecoration: OtpPinFieldDecoration.defaultPinBoxDecoration,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 34.r),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 50.h,
                        ),
                        CustomSubmitButton(
                          title: "Submit",
                          onTap: () {
                            controller.checkValidation();
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Obx(() => controller.isLoading.value ? const LoaderWidget() : const SizedBox.shrink())
        ],
      ),
    );
  }
}
