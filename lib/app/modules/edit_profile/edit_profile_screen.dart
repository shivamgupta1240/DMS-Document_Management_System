import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/core/widget/custom_appbar.dart';
import 'package:document_management_system/app/core/widget/custom_textfield.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/modules/edit_profile/edit_profile_binding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

// ignore: use_key_in_widget_constructors
class EditProfileScreen extends BaseView<EditProfileController> {
  @override
  Widget vBuilder(BuildContext context, controller) {
    return Scaffold(
      backgroundColor: AppColors.newColor0,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                Container(
                  color: AppColors.newColor43,
                  child: Padding(
                    padding: EdgeInsets.only(left: 34.r, right: 34.r, bottom: 15.r),
                    child: const CustomAppBar(title: "Edit Profile"),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Stack(
                      children: [
                        Align(
                          alignment: Alignment.center,
                          child: Container(
                            color: AppColors.newColor43,
                            width: Get.width,
                            alignment: Alignment.center,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height: 15.r,
                                ),
                                GestureDetector(
                                  onTap: () {},
                                  child: Stack(
                                    alignment: Alignment.topRight,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(100.r),
                                        child: Image.network(
                                          "https://www.profilebakery.com/wp-content/uploads/2023/04/LINKEDIN-Profile-Picture-AI.jpg",
                                          fit: BoxFit.cover,
                                          height: 149.r,
                                          width: 149.r,
                                        ),
                                      ),
                                      SvgPicture.asset(
                                        "${AppValues.imagePath}new_cam.svg",
                                        height: 36.r,
                                        width: 36.r,
                                        fit: BoxFit.cover,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(top: 164.r),
                          child: Container(
                            color: AppColors.newColor43,
                            child: Padding(
                              padding: EdgeInsets.only(top: 46.r),
                              child: Container(
                                width: Get.width,
                                decoration: BoxDecoration(
                                  color: AppColors.newColor0,
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(45.r),
                                    topRight: Radius.circular(45.r),
                                  ),
                                ),
                                padding: EdgeInsets.symmetric(horizontal: 34.r),
                                child: Column(
                                  children: [
                                    SizedBox(
                                      height: 60.r,
                                    ),
                                    CustomTextField(
                                      onTap: () {
                                        controller.update();
                                      },
                                      onEditingComplete: () {
                                        controller.emailFocusNode.requestFocus();
                                        controller.update();
                                      },
                                      textInputAction: TextInputAction.none,
                                      focusNode: controller.nameFocusNode,
                                      textCapitalization: TextCapitalization.words,
                                      onChanged: (p0) {
                                        controller.update();
                                      },
                                      controller: controller.nameController,
                                      keyboardType: TextInputType.text,
                                      labelWidget: Text(
                                        "Name",
                                        style: nexaTRegular.copyWith(
                                          fontSize: 14.sp,
                                          color: controller.nameFocusNode.hasFocus ? AppColors.newColor59 : AppColors.newColor1,
                                        ),
                                      ),
                                      suffixIcon: controller.nameController.text.trim().isNotEmpty
                                          ? GestureDetector(
                                              onTap: () {
                                                controller.nameController.clear();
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
                                      height: 30.r,
                                    ),
                                    CustomTextField(
                                      onTap: () {
                                        controller.update();
                                      },
                                      onEditingComplete: () {
                                        controller.passwordFocusNode.requestFocus();
                                        controller.update();
                                      },
                                      textInputAction: TextInputAction.none,
                                      focusNode: controller.emailFocusNode,
                                      controller: controller.emailController,
                                      keyboardType: TextInputType.emailAddress,
                                      labelWidget: Text(
                                        "E-Mail",
                                        style: nexaTRegular.copyWith(
                                          fontSize: 14.sp,
                                          color: controller.emailFocusNode.hasFocus ? AppColors.newColor59 : AppColors.newColor1,
                                        ),
                                      ),
                                      suffixIcon: controller.emailController.text.trim().isNotEmpty
                                          ? GestureDetector(
                                              onTap: () {
                                                controller.emailController.clear();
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
                                      height: 30.r,
                                    ),
                                    CustomTextField(
                                      onTap: () {
                                        controller.update();
                                      },
                                      onEditingComplete: () {
                                        controller.mobileFocusNode.requestFocus();
                                        controller.update();
                                      },
                                      textInputAction: TextInputAction.none,
                                      focusNode: controller.passwordFocusNode,
                                      controller: controller.passwordController,
                                      keyboardType: TextInputType.text,
                                      labelWidget: Text(
                                        "Password",
                                        style: nexaTRegular.copyWith(
                                          fontSize: 14.sp,
                                          color: controller.passwordFocusNode.hasFocus ? AppColors.newColor59 : AppColors.newColor1,
                                        ),
                                      ),
                                      suffixIcon: controller.passwordController.text.trim().isNotEmpty
                                          ? GestureDetector(
                                              onTap: () {
                                                controller.passwordController.clear();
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
                                      height: 30.r,
                                    ),
                                    CustomTextField(
                                      onTap: () {
                                        controller.update();
                                      },
                                      onEditingComplete: () {
                                        controller.mobileFocusNode.unfocus();
                                        controller.update();
                                      },
                                      focusNode: controller.mobileFocusNode,
                                      textInputAction: TextInputAction.done,
                                      controller: controller.mobileController,
                                      keyboardType: TextInputType.phone,
                                      labelWidget: Text(
                                        "Mobile No.",
                                        style: nexaTRegular.copyWith(
                                          fontSize: 14.sp,
                                          color: controller.mobileFocusNode.hasFocus ? AppColors.newColor59 : AppColors.newColor1,
                                        ),
                                      ),
                                      suffixIcon: controller.mobileController.text.trim().isNotEmpty
                                          ? GestureDetector(
                                              onTap: () {
                                                controller.mobileController.clear();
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
                                    Row(
                                      children: [
                                        Expanded(
                                          child: GestureDetector(
                                            onTap: () {
                                              Get.back();
                                            },
                                            child: Container(
                                              padding: EdgeInsets.symmetric(vertical: 13.r),
                                              decoration: BoxDecoration(
                                                color: AppColors.newColor0,
                                                borderRadius: BorderRadius.circular(15.r),
                                                border: Border.all(
                                                  color: AppColors.newColor60,
                                                  width: 1.r,
                                                ),
                                              ),
                                              alignment: Alignment.center,
                                              child: Text(
                                                "Cancel",
                                                style: nexaTXBold.copyWith(
                                                  fontSize: 18.sp,
                                                  color: AppColors.newColor1,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 38.r,
                                        ),
                                        Expanded(
                                          child: GestureDetector(
                                            onTap: () {
                                              controller.checkValidation();
                                            },
                                            child: Container(
                                              padding: EdgeInsets.symmetric(vertical: 13.r),
                                              decoration: BoxDecoration(
                                                color: AppColors.newColor2,
                                                borderRadius: BorderRadius.circular(15.r),
                                              ),
                                              alignment: Alignment.center,
                                              child: Text(
                                                "Upload",
                                                style: nexaTXBold.copyWith(
                                                  fontSize: 18.sp,
                                                  color: AppColors.newColor0,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 40.r,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Obx(() => controller.isLoading.value ? const LoaderWidget() : const SizedBox.shrink())
        ],
      ),
    );
  }
}
