import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/core/widget/custom_appbar.dart';
import 'package:document_management_system/app/core/widget/custom_submit_button.dart';
import 'package:document_management_system/app/core/widget/custom_textfield.dart';
import 'package:document_management_system/app/core/widget/file_list_widget.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/modules/change_password/change_password_binding.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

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
                  const CustomAppBar(title: "Change Password", isBaseScreen: false),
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
                          Focus(
                            focusNode: controller.oldPasswordFocusNode,
                            onFocusChange: (value) {
                              controller.isOldPasswordSelected = value;
                              controller.update();
                            },
                            child: CustomTextField(
                              onChanged: (p0) {
                                controller.update();
                              },
                              controller: controller.oldPasswordController,
                              keyboardType: TextInputType.text,
                              labelWidget: Text(
                                "Old Password",
                                style: nexaTRegular.copyWith(
                                  fontSize: 14.sp,
                                  color: controller.isOldPasswordSelected ? AppColors.newColor59 : AppColors.newColor1,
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
                                          "assets/images/cross.svg",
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
                          ),
                          SizedBox(
                            height: 25.r,
                          ),
                          Focus(
                            focusNode: controller.newPasswordFocusNode,
                            onFocusChange: (value) {
                              controller.isNewPasswordSelected = value;
                              controller.update();
                            },
                            child: CustomTextField(
                              onChanged: (p0) {
                                controller.update();
                              },
                              controller: controller.newPasswordController,
                              keyboardType: TextInputType.text,
                              labelWidget: Text(
                                "New Password",
                                style: nexaTRegular.copyWith(
                                  fontSize: 14.sp,
                                  color: controller.isNewPasswordSelected ? AppColors.newColor59 : AppColors.newColor1,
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
                                          "assets/images/cross.svg",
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
                          ),
                          SizedBox(
                            height: 25.r,
                          ),
                          Focus(
                            focusNode: controller.confirmPasswordFocusNode,
                            onFocusChange: (value) {
                              controller.isConfirmPasswordSelected = value;
                              controller.update();
                            },
                            child: CustomTextField(
                              onChanged: (p0) {
                                controller.update();
                              },
                              controller: controller.confirmPasswordController,
                              keyboardType: TextInputType.text,
                              labelWidget: Text(
                                "Confirm Password",
                                style: nexaTRegular.copyWith(
                                  fontSize: 14.sp,
                                  color: controller.isConfirmPasswordSelected ? AppColors.newColor59 : AppColors.newColor1,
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
                                          "assets/images/cross.svg",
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
