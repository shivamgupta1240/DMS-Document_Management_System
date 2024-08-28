import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/core/widget/custom_appbar.dart';
import 'package:document_management_system/app/core/widget/file_list_widget.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/modules/trash/trash_binding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

// ignore: use_key_in_widget_constructors
class TrashScreen extends BaseView<TrashController> {
  @override
  Widget vBuilder(BuildContext context, controller) {
    return Scaffold(
      backgroundColor: AppColors.newColor0,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 34.r),
                  child: const CustomAppBar(title: "Trash"),
                ),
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
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 34.r),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    "Trash",
                                    style: nexaTRegular.copyWith(
                                      fontSize: 20.sp,
                                      color: AppColors.newColor1,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 15.r,
                                  ),
                                  SvgPicture.asset(
                                    "${AppValues.imagePath}arrow.svg",
                                    height: 18.r,
                                    width: 18.r,
                                    fit: BoxFit.cover,
                                  ),
                                ],
                              ),
                              GestureDetector(
                                onTap: () {
                                  trashDialog(context);
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    SvgPicture.asset(
                                      "${AppValues.imagePath}dust.svg",
                                      height: 18.r,
                                      width: 14.82.r,
                                      fit: BoxFit.cover,
                                    ),
                                    SizedBox(
                                      width: 12.r,
                                    ),
                                    Text(
                                      "Empty Trash",
                                      style: nexaTBold.copyWith(
                                        fontSize: 12.sp,
                                        color: AppColors.newColor2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 24.r,
                        ),
                        ListView.builder(
                          itemCount: 3,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: EdgeInsets.symmetric(horizontal: 34.r),
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            final primaryColor = AppColors.primaryColors[index % AppColors.primaryColors.length];
                            final secondaryColor = AppColors.secondaryColors[index % AppColors.secondaryColors.length];
                            final shareColor = AppColors.shareColors[index % AppColors.shareColors.length];
                            final shareTextColor = AppColors.shareTextColors[index % AppColors.shareTextColors.length];
                            return FileListWidget(
                              primaryColor: primaryColor,
                              secondaryColor: secondaryColor,
                              index: index,
                              shareColor: shareColor,
                              shareTextColor: shareTextColor,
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
          Obx(() => controller.isLoading.value ? const LoaderWidget() : const SizedBox.shrink())
        ],
      ),
    );
  }

  Future<void> trashDialog(context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.newColor0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
          ),
          contentPadding: EdgeInsets.zero,
          content: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              color: AppColors.newColor0,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 20.r,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 27.r),
                  child: Text(
                    "Trash",
                    style: nexaTBold.copyWith(
                      fontSize: 20.sp,
                      color: AppColors.newColor2,
                    ),
                  ),
                ),
                SizedBox(
                  height: 11.r,
                ),
                Container(
                  height: 1.r,
                  color: AppColors.newColor52,
                ),
                SizedBox(
                  height: 15.r,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 27.r),
                  child: Text(
                    "Are you sure you want to empty trash?",
                    style: nexaTRegular.copyWith(
                      fontSize: 12.sp,
                      color: AppColors.newColor45,
                    ),
                  ),
                ),
                SizedBox(
                  height: 20.r,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 27.r),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 25.r, vertical: 7.r),
                          decoration: BoxDecoration(
                            color: AppColors.newColor0,
                            borderRadius: BorderRadius.circular(5.r),
                            border: Border.all(
                              width: 1.r,
                              color: AppColors.newColor1,
                            ),
                          ),
                          child: Text(
                            "Cancel",
                            style: nexaTBold.copyWith(
                              fontSize: 12.sp,
                              color: AppColors.newColor45,
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 25.r, vertical: 7.r),
                          decoration: BoxDecoration(
                            color: AppColors.newColor2,
                            borderRadius: BorderRadius.circular(5.r),
                          ),
                          child: Text(
                            "Empty",
                            style: nexaTBold.copyWith(
                              fontSize: 12.sp,
                              color: AppColors.newColor0,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 36.r,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
