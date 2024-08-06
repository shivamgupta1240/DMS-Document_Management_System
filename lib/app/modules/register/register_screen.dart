import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/widget/custom_submit_button.dart';
import 'package:document_management_system/app/core/widget/custom_textfield.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/modules/register/register_binding.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class RegisterScreen extends BaseView<RegisterController> {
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
                    "https://dm0qx8t0i9gc9.cloudfront.net/thumbnails/video/NrM0QFs3gilniuv44/videoblocks-woman-typing-on-laptop-keyboard-in-the-office-close-up-woman-hands-writing-on-laptop-computer-keyboard_bsj1o6uhv_thumbnail-1080_01.png",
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
                            controller: controller.phoneController,
                            keyboardType: TextInputType.phone,
                            maxLines: 1,
                            minLines: 1,
                            labelWidget: const Text(
                              'Mobile Number',
                              style: TextStyle(
                                color: Colors.grey,
                              ),
                            ),
                            prefixIcon: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10.r),
                              child: Icon(
                                Icons.phone,
                                color: Colors.grey,
                                size: 18.r,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 30.r,
                          ),
                          CustomSubmitButton(
                            title: "Register",
                            onTap: () {
                              controller.checkValidation();
                            },
                          ),
                        ],
                      ),
                      RichText(
                        text: TextSpan(
                          text: "Already have an account? ",
                          style: const TextStyle(
                            color: Colors.black,
                          ),
                          children: <TextSpan>[
                            TextSpan(
                              text: 'Login',
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  FocusManager.instance.primaryFocus?.unfocus();
                                  Get.offNamed(RouterName.login);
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
