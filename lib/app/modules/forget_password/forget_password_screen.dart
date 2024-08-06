import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/widget/custom_submit_button.dart';
import 'package:document_management_system/app/core/widget/custom_textfield.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/modules/forget_password/forget_password_binding.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ForgetPasswordScreen extends BaseView<ForgetPasswordController> {
  @override
  Widget vBuilder(BuildContext context, controller) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      FocusManager.instance.primaryFocus?.unfocus();
                      Get.back();
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 15.r),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.arrow_back,
                            color: Colors.blue,
                          ),
                          SizedBox(
                            width: 20.r,
                          ),
                          Text(
                            "Back",
                            style: TextStyle(
                              fontSize: 15.r,
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20.r,
                  ),
                  Text(
                    "Reset Password",
                    style: TextStyle(
                      fontSize: 22.r,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(
                    height: 10.r,
                  ),
                  Text(
                    "Enter the email associated with your account and we'll send an email with instructions to reset your password.",
                    style: TextStyle(
                      fontSize: 15.r,
                      color: Colors.black.withOpacity(0.5),
                    ),
                  ),
                  SizedBox(
                    height: 40.r,
                  ),
                  CustomTextField(
                    controller: controller.emailController,
                    keyboardType: TextInputType.emailAddress,
                    maxLines: 1,
                    minLines: 1,
                    labelWidget: const Text(
                      'Email ID',
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                    prefixIcon: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.r),
                      child: Text(
                        "@",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16.r,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 30.r,
                  ),
                  CustomSubmitButton(
                    title: "Send",
                    onTap: () {
                      controller.checkValidation();
                    },
                  ),
                ],
              ),
            ),
          ),
          Obx(() => controller.isLoading.value
              ? const LoaderWidget()
              : const SizedBox.shrink())
        ],
      ),
    );
  }
}
