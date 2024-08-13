import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/core/widget/custom_appbar.dart';
import 'package:document_management_system/app/core/widget/custom_search_widget.dart';
import 'package:document_management_system/app/core/widget/file_list_widget.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/core/widget/project_grid_widget.dart';
import 'package:document_management_system/app/modules/shared_with_me/shared_with_me_binding.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SharedWithMeScreen extends BaseView<SharedWithMeController> {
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
                  child: const CustomAppBar(title: "Shared With Me", isBaseScreen: false),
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
                          height: 25.r,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 34.r),
                          child: CustomSearchWidget(
                            controller: controller.searchController,
                          ),
                        ),
                        SizedBox(
                          height: 30.r,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 34.r),
                          child: Container(
                            height: 70.r,
                            width: Get.width,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15.r),
                              color: AppColors.newColor0,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.4), //color of shadow
                                  spreadRadius: 1,
                                  blurRadius: 5,
                                  offset: const Offset(0, 2), // changes position of shadow
                                ),
                              ],
                            ),
                            alignment: Alignment.center,
                            child: ListView.builder(
                              itemCount: controller.projectList.length,
                              padding: EdgeInsets.symmetric(horizontal: 9.r),
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                var project = controller.projectList[index];
                                return Align(
                                  alignment: Alignment.center,
                                  child: GestureDetector(
                                    onTap: () {
                                      controller.selectedProject = project;
                                      controller.update();
                                    },
                                    child: Stack(
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.only(left: 9.r, right: 9.r, bottom: 8.r, top: 8.r),
                                          child: Text(
                                            project,
                                            style: project == controller.selectedProject
                                                ? nexaTHeavy.copyWith(
                                                    fontSize: 16.sp,
                                                    color: AppColors.newColor2,
                                                  )
                                                : nexaTRegular.copyWith(fontSize: 16.sp, color: AppColors.newColor1),
                                          ),
                                        ),
                                        if (project == controller.selectedProject) ...[
                                          Positioned(
                                            left: 0,
                                            right: 0,
                                            bottom: 0,
                                            child: Center(
                                              child: Container(
                                                height: 7.r,
                                                width: 7.r,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(100.r),
                                                  color: AppColors.newColor2,
                                                ),
                                              ),
                                            ),
                                          )
                                        ],
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 36.r,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 34.r),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                "Gujarat Projects",
                                style: nexaTBold.copyWith(
                                  fontSize: 20.sp,
                                  color: AppColors.newColor1,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  // controller.bottomNavController.changeIndex(1);
                                  // controller.update();
                                },
                                child: Text(
                                  "See More",
                                  style: nexaTBold.copyWith(
                                    fontSize: 14.sp,
                                    color: AppColors.newColor2,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 26.r,
                        ),
                        GridView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.symmetric(horizontal: 34.r),
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 173.r / 198.r,
                            crossAxisSpacing: 12.r,
                            mainAxisSpacing: 12.r,
                          ),
                          itemCount: 2,
                          itemBuilder: (BuildContext context, int index) {
                            final primaryColor = AppColors.primaryColors[index % AppColors.primaryColors.length];
                            final secondaryColor = AppColors.secondaryColors[index % AppColors.secondaryColors.length];
                            final ternaryColor = AppColors.ternaryColors[index % AppColors.ternaryColors.length];
                            return ProjectGridWidget(
                              primaryColor: primaryColor,
                              secondaryColor: secondaryColor,
                              ternaryColor: ternaryColor,
                              index: index,
                            );
                          },
                        ),
                        SizedBox(
                          height: 32.r,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 34.r),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                "Recent Documents",
                                style: nexaTBold.copyWith(
                                  fontSize: 20.sp,
                                  color: AppColors.newColor1,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  // controller.bottomNavController.changeIndex(2);
                                  // controller.update();
                                },
                                child: Text(
                                  "See More",
                                  style: nexaTBold.copyWith(
                                    fontSize: 14.sp,
                                    color: AppColors.newColor2,
                                  ),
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
}
