import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/core/widget/custom_appbar.dart';
import 'package:document_management_system/app/core/widget/custom_submit_button.dart';
import 'package:document_management_system/app/core/widget/custom_textfield.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/modules/change_password/change_password_binding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

// ignore: use_key_in_widget_constructors
class ChangePasswordScreen extends BaseView<ChangePasswordController> {
  @override
  Widget vBuilder(BuildContext context, controller) {
    return Scaffold(
      backgroundColor: AppColors.newColor0,
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 34.r),
              child: Column(
                children: [
                  const CustomAppBar(title: "Change Password"),
                  SizedBox(
                    height: 15.r,
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 30.r,
                          ),
                          CustomTextField(
                            onTap: () {
                              controller.update();
                            },
                            onEditingComplete: () {
                              controller.newPasswordFocusNode.requestFocus();
                              controller.update();
                            },
                            textInputAction: TextInputAction.none,
                            focusNode: controller.oldPasswordFocusNode,
                            controller: controller.oldPasswordController,
                            keyboardType: TextInputType.text,
                            labelWidget: Text(
                              "Old Password",
                              style: nexaTRegular.copyWith(
                                fontSize: 14.sp,
                                color: controller.oldPasswordFocusNode.hasFocus ? AppColors.newColor59 : AppColors.newColor1,
                              ),
                            ),
                            suffixIcon: controller.oldPasswordController.text.trim().isNotEmpty
                                ? GestureDetector(
                                    onTap: () {
                                      controller.oldPasswordController.clear();
                                      controller.update();
                                    },
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 13.r),
                                      child: SvgPicture.asset(
                                        "${AppValues.imagePath}cross.svg",
                                        width: 18.w,
                                        height: 18.w,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  )
                                : Padding(
                                    padding: EdgeInsets.only(right: 15.r),
                                    child: const SizedBox.shrink(),
                                  ),
                            maxLines: 1,
                            minLines: 1,
                            obscureText: false,
                            prefixIcon: Padding(
                              padding: EdgeInsets.only(left: 15.r),
                              child: const SizedBox.shrink(),
                            ),
                          ),
                          SizedBox(
                            height: 25.r,
                          ),
                          CustomTextField(
                            onTap: () {
                              controller.update();
                            },
                            onEditingComplete: () {
                              controller.confirmPasswordFocusNode.requestFocus();
                              controller.update();
                            },
                            textInputAction: TextInputAction.none,
                            focusNode: controller.newPasswordFocusNode,
                            controller: controller.newPasswordController,
                            keyboardType: TextInputType.text,
                            labelWidget: Text(
                              "New Password",
                              style: nexaTRegular.copyWith(
                                fontSize: 14.sp,
                                color: controller.newPasswordFocusNode.hasFocus ? AppColors.newColor59 : AppColors.newColor1,
                              ),
                            ),
                            suffixIcon: controller.newPasswordController.text.trim().isNotEmpty
                                ? GestureDetector(
                                    onTap: () {
                                      controller.newPasswordController.clear();
                                      controller.update();
                                    },
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 13.r),
                                      child: SvgPicture.asset(
                                        "${AppValues.imagePath}cross.svg",
                                        width: 18.w,
                                        height: 18.w,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  )
                                : Padding(
                                    padding: EdgeInsets.only(right: 15.r),
                                    child: const SizedBox.shrink(),
                                  ),
                            maxLines: 1,
                            minLines: 1,
                            obscureText: false,
                            prefixIcon: Padding(
                              padding: EdgeInsets.only(left: 15.r),
                              child: const SizedBox.shrink(),
                            ),
                          ),
                          SizedBox(
                            height: 25.r,
                          ),
                          CustomTextField(
                            onTap: () {
                              controller.update();
                            },
                            onEditingComplete: () {
                              controller.confirmPasswordFocusNode.unfocus();
                              controller.update();
                            },
                            focusNode: controller.confirmPasswordFocusNode,
                            textInputAction: TextInputAction.done,
                            controller: controller.confirmPasswordController,
                            keyboardType: TextInputType.text,
                            labelWidget: Text(
                              "Confirm Password",
                              style: nexaTRegular.copyWith(
                                fontSize: 14.sp,
                                color: controller.confirmPasswordFocusNode.hasFocus ? AppColors.newColor59 : AppColors.newColor1,
                              ),
                            ),
                            suffixIcon: controller.confirmPasswordController.text.trim().isNotEmpty
                                ? GestureDetector(
                                    onTap: () {
                                      controller.confirmPasswordController.clear();
                                      controller.update();
                                    },
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 13.r),
                                      child: SvgPicture.asset(
                                        "${AppValues.imagePath}cross.svg",
                                        width: 18.w,
                                        height: 18.w,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  )
                                : Padding(
                                    padding: EdgeInsets.only(right: 15.r),
                                    child: const SizedBox.shrink(),
                                  ),
                            maxLines: 1,
                            minLines: 1,
                            obscureText: false,
                            prefixIcon: Padding(
                              padding: EdgeInsets.only(left: 15.r),
                              child: const SizedBox.shrink(),
                            ),
                          ),
                          SizedBox(
                            height: 50.r,
                          ),
                          CustomSubmitButton(
                            title: "Save",
                            onTap: () {
                              controller.checkValidation();
                            },
                          ),
                          SizedBox(
                            height: 70.r,
                          ),
                        ],
                      ),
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
