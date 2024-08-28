import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/core/widget/drawer_widget.dart';
import 'package:document_management_system/app/core/widget/file_list_widget.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/core/widget/project_grid_widget.dart';
import 'package:document_management_system/app/modules/dashboard/dashboard_binding.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

// ignore: use_key_in_widget_constructors
class DashboardScreen extends BaseView<DashboardController> {
  @override
  Widget vBuilder(BuildContext context, controller) {
    return Scaffold(
      backgroundColor: AppColors.newColor0,
      key: controller.scaffoldKey,
      drawer: drawerWidget(context),
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                SizedBox(
                  height: 5.r,
                ),
                Padding(
                  padding: EdgeInsets.only(left: 19.r, right: 29.r),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          FocusManager.instance.primaryFocus?.unfocus();
                          controller.scaffoldKey.currentState?.openDrawer();
                        },
                        child: Container(
                          color: Colors.transparent,
                          padding: EdgeInsets.all(15.r),
                          child: SvgPicture.asset(
                            "${AppValues.imagePath}more.svg",
                            height: 18.r,
                            width: 4.r,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(100.r),
                            child: Image.network(
                              "https://www.profilebakery.com/wp-content/uploads/2023/04/LINKEDIN-Profile-Picture-AI.jpg",
                              fit: BoxFit.cover,
                              height: 36.r,
                              width: 36.r,
                            ),
                          ),
                          SizedBox(
                            width: 13.r,
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.toNamed(RouterName.notification);
                            },
                            child: Container(
                              color: Colors.transparent,
                              padding: EdgeInsets.all(5.r),
                              child: SvgPicture.asset(
                                "${AppValues.imagePath}noti.svg",
                                height: 24.r,
                                width: 24.r,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 16.r,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(
                          height: 15.r,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 34.r),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    RichText(
                                      text: TextSpan(
                                        text: 'Hello, ',
                                        style: nexaTBold.copyWith(
                                          fontSize: 30.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.newColor1,
                                        ),
                                        children: <TextSpan>[
                                          TextSpan(
                                            text: "John",
                                            style: nexaTBold.copyWith(
                                              fontSize: 30.sp,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.newColor31,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: 5.r,
                                    ),
                                    RichText(
                                      text: TextSpan(
                                        text: 'Welcome to ',
                                        style: nexaTBold.copyWith(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.newColor1,
                                        ),
                                        children: <TextSpan>[
                                          TextSpan(
                                            text: "SHAReDOCS",
                                            style: nexaTBold.copyWith(
                                              fontSize: 18.sp,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.newColor2,
                                            ),
                                          ),
                                          const TextSpan(
                                            text: " Project",
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SvgPicture.asset(
                                "${AppValues.imagePath}search.svg",
                                height: 54.r,
                                width: 42.r,
                                fit: BoxFit.cover,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 26.r,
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
                                  controller.mainController.selectedPage = "Folders";
                                  controller.bottomNavController.changeIndex(1);
                                  controller.update();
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
                                  controller.mainController.selectedPage = "Files";
                                  controller.bottomNavController.changeIndex(2);
                                  controller.update();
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

  drawerWidget(BuildContext context) {
    return const DrawerWidget();
  }
}
