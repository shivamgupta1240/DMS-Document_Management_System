// ignore_for_file: deprecated_member_use

import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/core/widget/custom_appbar.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/modules/notification/notification_binding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

// ignore: use_key_in_widget_constructors
class NotificationScreen extends BaseView<NotificationController> {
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
                  const CustomAppBar(title: "Notification", hideNotification: true),
                  SizedBox(
                    height: 15.r,
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 25.r,
                          ),
                          Container(
                            padding: EdgeInsets.all(8.r),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.r),
                              color: AppColors.newColor43,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      controller.isUnreadSelected = true;
                                      controller.update();
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(vertical: 7.r),
                                      decoration: controller.isUnreadSelected
                                          ? BoxDecoration(
                                              borderRadius: BorderRadius.circular(8.r),
                                              color: AppColors.newColor0,
                                            )
                                          : const BoxDecoration(),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset(
                                            "${AppValues.imagePath}unread.svg",
                                            height: 14.w,
                                            width: 18.w,
                                            color: controller.isUnreadSelected ? AppColors.newColor1 : AppColors.newColor44,
                                            fit: BoxFit.cover,
                                          ),
                                          SizedBox(
                                            width: 8.r,
                                          ),
                                          Text(
                                            "Unread",
                                            style: nexaTRegular.copyWith(
                                              fontSize: 14.sp,
                                              color: controller.isUnreadSelected ? AppColors.newColor1 : AppColors.newColor44,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 8.r,
                                          ),
                                          controller.isUnreadSelected
                                              ? Container(
                                                  height: 22.w,
                                                  width: 22.w,
                                                  decoration: const BoxDecoration(
                                                    color: AppColors.newColor2,
                                                    shape: BoxShape.circle,
                                                  ),
                                                  alignment: Alignment.center,
                                                  child: Text(
                                                    "11",
                                                    style: nexaTRegular.copyWith(
                                                      fontSize: 11.sp,
                                                      color: AppColors.newColor0,
                                                    ),
                                                  ),
                                                )
                                              : SizedBox(
                                                  height: 22.w,
                                                  width: 22.w,
                                                ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 6.r,
                                ),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      controller.isUnreadSelected = false;
                                      controller.update();
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(vertical: 7.r),
                                      decoration: !controller.isUnreadSelected
                                          ? BoxDecoration(
                                              borderRadius: BorderRadius.circular(8.r),
                                              color: AppColors.newColor0,
                                            )
                                          : const BoxDecoration(),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset(
                                            "${AppValues.imagePath}read.svg",
                                            height: 14.w,
                                            width: 18.w,
                                            fit: BoxFit.cover,
                                            color: !controller.isUnreadSelected ? AppColors.newColor1 : AppColors.newColor44,
                                          ),
                                          SizedBox(
                                            width: 8.r,
                                          ),
                                          Text(
                                            "Read",
                                            style: nexaTRegular.copyWith(
                                              fontSize: 14.sp,
                                              color: !controller.isUnreadSelected ? AppColors.newColor1 : AppColors.newColor44,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 40.r,
                          ),
                          ListView.builder(
                            itemCount: 12,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              final color = AppColors.notificationColors[index % AppColors.notificationColors.length];
                              return notificationWidget(
                                fillColor: color,
                              );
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

  notificationWidget({required Color fillColor}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.r),
      child: Container(
        padding: EdgeInsets.all(20.r),
        decoration: BoxDecoration(
          color: fillColor,
          borderRadius: BorderRadius.circular(15.r),
        ),
        child: Column(
          children: [
            Text(
              "SHAR Invoice Report has been updated by Hiren ",
              style: nexaTRegular.copyWith(
                fontSize: 14.sp,
                color: AppColors.newColor45,
              ),
            ),
            SizedBox(
              height: 13.r,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SvgPicture.asset(
                  "${AppValues.imagePath}clock.svg",
                  height: 12.w,
                  width: 12.w,
                  fit: BoxFit.cover,
                ),
                SizedBox(
                  width: 8.r,
                ),
                Text(
                  "2 days ago",
                  style: nexaTBold.copyWith(
                    fontSize: 10.sp,
                    color: AppColors.newColor46,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
