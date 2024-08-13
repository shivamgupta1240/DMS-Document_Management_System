import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/core/widget/custom_appbar.dart';
import 'package:document_management_system/app/core/widget/file_list_widget.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/modules/my_favorite/my_favorite_binding.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class MyFavoriteScreen extends BaseView<MyFavoriteController> {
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
                  child: const CustomAppBar(title: "My Favorite", isBaseScreen: false),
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
                        Container(
                          width: Get.width,
                          margin: EdgeInsets.symmetric(horizontal: 34.r),
                          height: 65.r,
                          padding: EdgeInsets.symmetric(vertical: 12.r),
                          decoration: BoxDecoration(
                            color: AppColors.newColor43,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: ListView.builder(
                            itemCount: controller.fileList.length,
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.symmetric(horizontal: 6.r),
                            itemBuilder: (context, index) {
                              var item = controller.fileList[index];
                              return Padding(
                                padding: EdgeInsets.symmetric(horizontal: 6.r),
                                child: GestureDetector(
                                  onTap: () {
                                    controller.selectedFile = item;
                                    controller.update();
                                  },
                                  child: Container(
                                    width: 100.r,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: controller.selectedFile == item ? AppColors.newColor2 : AppColors.newColor0,
                                      borderRadius: BorderRadius.circular(10.r),
                                    ),
                                    child: Text(
                                      item,
                                      style: nexaTRegular.copyWith(
                                        fontSize: 13.sp,
                                        color: controller.selectedFile == item ? AppColors.newColor0 : AppColors.newColor1,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(
                          height: 30.r,
                        ),
                        ListView.builder(
                          itemCount: 10,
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
}
