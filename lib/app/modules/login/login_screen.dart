// ignore_for_file: deprecated_member_use

import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/core/widget/custom_submit_button.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/core/widget/new_custom_textfield.dart';
import 'package:document_management_system/app/modules/login/login_binding.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

// ignore: use_key_in_widget_constructors
class LoginScreen extends BaseView<LoginController> {
  @override
  Widget vBuilder(BuildContext context, controller) {
    return Scaffold(
      backgroundColor: AppColors.newColor0,
      body: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 34.r),
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: SizedBox(
                height: Get.height * 0.87,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Welcome",
                      style: nexaTBold.copyWith(
                        fontSize: 46.sp,
                        color: AppColors.newColor2,
                      ),
                    ),
                    Text(
                      "back!",
                      style: nexaTBold.copyWith(
                        fontSize: 46.sp,
                        color: AppColors.newColor1,
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Text(
                      "Lorem ipsum dolor sit amet consectetur. Hendrerit nulla ornare pharetra elit erat",
                      style: nexaTRegular.copyWith(
                        fontSize: 14.3.sp,
                        color: AppColors.newColor32,
                      ),
                    ),
                    SizedBox(
                      height: 40.h,
                    ),
                    NewCustomTextField(
                      controller: controller.emailController,
                      keyboardType: TextInputType.emailAddress,
                      hintText: "Email ID",
                      prefixIcon: SvgPicture.asset(
                        "${AppValues.imagePath}email.svg",
                        height: 24.r,
                        width: 27.r,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    NewCustomTextField(
                      textInputAction: TextInputAction.done,
                      controller: controller.passwordController,
                      keyboardType: TextInputType.visiblePassword,
                      obscureText: controller.isPasswordVisible,
                      hintText: "Password",
                      prefixIcon: SvgPicture.asset(
                        "${AppValues.imagePath}lock.svg",
                        height: 30.r,
                        width: 23.95.r,
                        fit: BoxFit.cover,
                      ),
                      suffixIcon: GestureDetector(
                        onTap: () {
                          controller.isPasswordVisible = !controller.isPasswordVisible;
                          controller.update();
                        },
                        child: SvgPicture.asset(
                          "${AppValues.imagePath}eyeoff.svg",
                          height: 24.r,
                          width: 27.r,
                          fit: BoxFit.cover,
                          color: controller.isPasswordVisible == false ? AppColors.newColor2 : AppColors.newColor35,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Checkbox(
                              value: controller.rememberMe,
                              onChanged: (value) {
                                controller.rememberMe = value!;
                                controller.update();
                              },
                              activeColor: AppColors.newColor2,
                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5.r),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                controller.rememberMe = !controller.rememberMe;
                                controller.update();
                              },
                              child: Text(
                                "Remember me",
                                style: nexaTRegular.copyWith(
                                  fontSize: 14.3.sp,
                                  color: AppColors.newColor32,
                                ),
                              ),
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: () {
                            FocusManager.instance.primaryFocus?.unfocus();
                            Get.toNamed(RouterName.forgetPassword);
                          },
                          child: Text(
                            "Forget password ?",
                            style: nexaTRegular.copyWith(
                              fontSize: 14.3.sp,
                              color: AppColors.newColor32,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 30.h,
                    ),
                    CustomSubmitButton(
                      title: "Login",
                      onTap: () {
                        controller.checkValidation();
                      },
                    ),
                    SizedBox(
                      height: 40.h,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 1.r,
                            color: AppColors.newColor36,
                          ),
                        ),
                        Text(
                          " Or ",
                          style: nexaTRegular.copyWith(
                            fontSize: 12.sp,
                            color: AppColors.newColor37,
                          ),
                        ),
                        Expanded(
                          child: Container(
                            height: 1.r,
                            color: AppColors.newColor36,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 40.h,
                    ),
                    Center(
                      child: RichText(
                        text: TextSpan(
                          text: 'Don’t have an account? ',
                          style: nexaTRegular.copyWith(
                            fontSize: 14.sp,
                            color: AppColors.newColor38,
                          ),
                          children: <TextSpan>[
                            TextSpan(
                              text: 'Register Now',
                              style: nexaTRegular.copyWith(
                                fontSize: 14.sp,
                                color: AppColors.newColor39,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  FocusManager.instance.primaryFocus?.unfocus();
                                  Get.offNamed(RouterName.register);
                                },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Obx(() => controller.isLoading.value ? const LoaderWidget() : const SizedBox.shrink())
        ],
      ),
    );
  }
}
