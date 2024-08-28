import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/modules/intro/intro_binding.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

// ignore: use_key_in_widget_constructors
class IntroScreen extends BaseView<IntroController> {
  @override
  Widget vBuilder(BuildContext context, controller) {
    return Scaffold(
      backgroundColor: AppColors.newColor0,
      body: Stack(
        children: [
          GestureDetector(
            onTap: () {
              FocusManager.instance.primaryFocus?.unfocus();
              Get.offNamed(RouterName.login);
            },
            child: Stack(
              children: [
                Image.asset(
                  "${AppValues.imagePath}splashScreen.png",
                  fit: BoxFit.cover,
                  height: Get.height,
                  width: Get.width,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40.r),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "WHERE DATA\nMEETS INNOVATION !",
                        style: nexaTBold.copyWith(
                          fontSize: 30.sp,
                          color: AppColors.newColor0,
                        ),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Text(
                        "Lorem ipsum dolor sit amet, consectetur adipiscing elit",
                        style: nexaTRegular.copyWith(
                          fontSize: 14.sp,
                          color: AppColors.newColor0,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          Obx(() => controller.isLoading.value ? const LoaderWidget() : const SizedBox.shrink())
        ],
      ),
    );
  }
}
