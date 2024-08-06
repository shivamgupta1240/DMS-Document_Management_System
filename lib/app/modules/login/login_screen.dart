import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/widget/custom_submit_button.dart';
import 'package:document_management_system/app/core/widget/custom_textfield.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/modules/login/login_binding.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LoginScreen extends BaseView<LoginController> {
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
                    "https://www.securitymagazine.com/ext/resources/SEC/2018/April/Account-Lockouts-Adaptive-Policies-Security-Magazine.jpg?1521734084",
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
                  padding: EdgeInsets.symmetric(horizontal: 40.r),
                  width: Get.width,
                  height: Get.height * 0.6,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        "SHARe Docs",
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 44.r,
                          fontWeight: FontWeight.bold,
                        ),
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
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          CustomTextField(
                            controller: controller.passwordController,
                            keyboardType: TextInputType.visiblePassword,
                            obscureText: controller.isPasswordVisible,
                            maxLines: 1,
                            minLines: 1,
                            labelWidget: const Text(
                              'Password',
                              style: TextStyle(
                                color: Colors.grey,
                              ),
                            ),
                            prefixIcon: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10.r),
                              child: Icon(
                                Icons.lock_open_outlined,
                                color: Colors.grey,
                                size: 18.r,
                              ),
                            ),
                            suffixIcon: GestureDetector(
                              onTap: () {
                                controller.isPasswordVisible =
                                    !controller.isPasswordVisible;
                                controller.update();
                              },
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 15.r),
                                child: Icon(
                                  !controller.isPasswordVisible
                                      ? Icons.remove_red_eye
                                      : Icons.remove_red_eye_outlined,
                                  color: Colors.grey,
                                  size: 22.r,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10.r,
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: GestureDetector(
                              onTap: () {
                                FocusManager.instance.primaryFocus?.unfocus();
                                Get.toNamed(RouterName.forgetPassword);
                              },
                              child: const Text(
                                "Forget Password?",
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 25.r,
                          ),
                          CustomSubmitButton(
                            title: "Login",
                            onTap: () {
                              controller.checkValidation();
                            },
                          ),
                        ],
                      ),
                      RichText(
                        text: TextSpan(
                          text: "Don't have an account? ",
                          style: const TextStyle(
                            color: Colors.black,
                          ),
                          children: <TextSpan>[
                            TextSpan(
                              text: 'Register Now',
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  FocusManager.instance.primaryFocus?.unfocus();
                                  Get.offNamed(RouterName.register);
                                },
                            ),
                          ],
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
