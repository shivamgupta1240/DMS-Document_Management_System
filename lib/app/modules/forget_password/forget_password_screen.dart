import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/core/widget/custom_submit_button.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/core/widget/new_custom_textfield.dart';
import 'package:document_management_system/app/modules/forget_password/forget_password_binding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

// ignore: use_key_in_widget_constructors
class ForgetPasswordScreen extends BaseView<ForgetPasswordController> {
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
                      "Forget",
                      style: nexaTBold.copyWith(
                        fontSize: 46.sp,
                        color: AppColors.newColor2,
                      ),
                    ),
                    Text(
                      "Password",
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
                      textInputAction: TextInputAction.done,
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
                      height: 50.h,
                    ),
                    CustomSubmitButton(
                      title: "Send",
                      onTap: () {
                        controller.checkValidation();
                      },
                    ),
                    SizedBox(
                      height: 22.h,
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
                      height: 22.h,
                    ),
                    GestureDetector(
                      onTap: () {
                        FocusManager.instance.primaryFocus?.unfocus();
                        Get.back();
                      },
                      child: Container(
                        width: Get.width,
                        padding: EdgeInsets.symmetric(vertical: 15.r),
                        decoration: BoxDecoration(
                          color: AppColors.newColor0,
                          borderRadius: BorderRadius.circular(15.r),
                          border: Border.all(
                            width: 1.r,
                            color: AppColors.newColor2,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              "${AppValues.imagePath}left.svg",
                              fit: BoxFit.cover,
                            ),
                            SizedBox(
                              width: 20.r,
                            ),
                            Text(
                              "Back to log in",
                              style: nexaTXBold.copyWith(
                                fontSize: 17.sp,
                                color: AppColors.newColor2,
                              ),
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
