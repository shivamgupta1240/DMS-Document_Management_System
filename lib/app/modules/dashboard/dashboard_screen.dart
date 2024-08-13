import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/core/widget/file_list_widget.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/core/widget/project_grid_widget.dart';
import 'package:document_management_system/app/modules/dashboard/dashboard_binding.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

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
                          controller.scaffoldKey.currentState?.openDrawer();
                        },
                        child: Container(
                          color: Colors.transparent,
                          padding: EdgeInsets.all(15.r),
                          child: SvgPicture.asset(
                            "assets/images/more.svg",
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
                                "assets/images/noti.svg",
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
                                "assets/images/search.svg",
                                height: 54.r,
                                width: 42.r,
                                fit: BoxFit.cover,
                              )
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

  Drawer drawerWidget(BuildContext context) {
    return Drawer(
      width: 204.w,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(21.31.r),
          bottomRight: Radius.circular(21.31.r),
        ),
      ),
      backgroundColor: Colors.transparent,
      child: Stack(
        // alignment: Alignment.topRight,
        children: [
          Padding(
            padding: EdgeInsets.only(right: 9.w),
            child: Container(
              width: 195.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(21.31.r),
                  bottomRight: Radius.circular(21.31.r),
                ),
                color: AppColors.newColor0,
              ),
              child: Padding(
                padding: EdgeInsets.only(left: 21.r, top: 54.r, right: 21.r),
                child: Column(
                  children: [
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(100.r),
                          child: Image.network(
                            "https://www.profilebakery.com/wp-content/uploads/2023/04/LINKEDIN-Profile-Picture-AI.jpg",
                            fit: BoxFit.cover,
                            height: 36.53.w,
                            width: 36.53.w,
                          ),
                        ),
                        SizedBox(
                          width: 9.w,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Super Admin",
                              style: nexaTRegular.copyWith(
                                fontSize: 8.37.sp,
                                color: AppColors.newColor54.withOpacity(0.4),
                              ),
                            ),
                            Text(
                              "Andrew Smith",
                              style: nexaTBold.copyWith(
                                fontSize: 10.65.sp,
                                color: AppColors.newColor54,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 13.r,
                    ),
                    Container(
                      height: 0.5.r,
                      decoration: const BoxDecoration(
                        gradient: AppColors.radialGradient,
                      ),
                    ),
                    SizedBox(
                      height: 13.r,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 15.r,
                        ),
                        Text(
                          "MENU",
                          style: nexaTBold.copyWith(
                            fontSize: 8.37.sp,
                            color: AppColors.newColor54.withOpacity(0.4),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 4.r,
                    ),
                    drawerTextWidget(
                      prefixIcon: SvgPicture.asset(
                        "assets/images/pro.svg",
                        height: 13.w,
                        width: 15.84.w,
                        fit: BoxFit.cover,
                        color: AppColors.newColor54.withOpacity(0.56),
                      ),
                      text: "Profile",
                      onTap: () {
                        controller.selectedPage = "Profile";
                        Get.back();
                        controller.bottomNavController.changeIndex(3);
                        controller.update();
                      },
                    ),
                    drawerTextWidget(
                      prefixIcon: SvgPicture.asset(
                        "assets/images/noti.svg",
                        height: 15.w,
                        width: 15.w,
                        fit: BoxFit.cover,
                        color: AppColors.newColor54.withOpacity(0.56),
                      ),
                      text: "Notification",
                      suffixIcon: Container(
                        height: 17.w,
                        width: 17.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: controller.selectedPage == "Notification" ? AppColors.newColor0 : AppColors.newColor43,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          "11",
                          textAlign: TextAlign.center,
                          style: nexaTBold.copyWith(
                            fontSize: 8.sp,
                            color: AppColors.newColor1,
                          ),
                        ),
                      ),
                      onTap: () {
                        controller.selectedPage = "Notification";
                        controller.update();
                        Get.back();
                        Get.toNamed(RouterName.notification);
                      },
                    ),
                    drawerTextWidget(
                      prefixIcon: SvgPicture.asset(
                        "assets/images/file.svg",
                        height: 15.w,
                        width: 15.w,
                        fit: BoxFit.cover,
                        color: AppColors.newColor54.withOpacity(0.56),
                      ),
                      text: "Files",
                      onTap: () {
                        controller.selectedPage = "Files";
                        Get.back();
                        controller.bottomNavController.changeIndex(2);
                        controller.update();
                      },
                    ),
                    drawerTextWidget(
                      prefixIcon: SvgPicture.asset(
                        "assets/images/folder.svg",
                        height: 14.w,
                        width: 14.84.w,
                        fit: BoxFit.cover,
                        color: AppColors.newColor54.withOpacity(0.56),
                      ),
                      text: "Folders",
                      onTap: () {
                        controller.selectedPage = "Folders";
                        Get.back();
                        controller.bottomNavController.changeIndex(1);
                        controller.update();
                      },
                    ),
                    drawerTextWidget(
                      prefixIcon: SvgPicture.asset(
                        "assets/images/privacy.svg",
                        height: 15.w,
                        width: 15.w,
                        fit: BoxFit.cover,
                        color: AppColors.newColor54.withOpacity(0.56),
                      ),
                      text: "Privacy Policy",
                      onTap: () {
                        Get.back();
                        Get.toNamed(RouterName.privacyPolicy);
                      },
                    ),
                    Container(
                      height: 0.5.r,
                      decoration: const BoxDecoration(
                        gradient: AppColors.radialGradient,
                      ),
                    ),
                    SizedBox(
                      height: 25.r,
                    ),
                    GestureDetector(
                      onTap: () {
                        logoutDialog(context);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 10.w),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.r),
                          color: AppColors.newColor2,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          "Log Out",
                          style: nexaTBold.copyWith(
                            color: AppColors.newColor0,
                            fontSize: 10.r,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: EdgeInsets.only(top: 65.h),
              child: SvgPicture.asset(
                "assets/images/pops.svg",
                height: 18.26.w,
                width: 18.26.w,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }

  drawerTextWidget({
    required Widget prefixIcon,
    required String text,
    Widget? suffixIcon,
    required void Function() onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(9.13.r),
          color: controller.selectedPage == text ? AppColors.newColor43 : AppColors.newColor0,
        ),
        child: Row(
          children: [
            Container(
              height: 20.w,
              width: 20.w,
              color: Colors.transparent,
              child: Center(
                child: prefixIcon,
              ),
            ),
            SizedBox(
              width: 10.w,
            ),
            Text(
              text,
              style: nexaTRegular.copyWith(
                fontSize: 10.sp,
                color: controller.selectedPage == text ? AppColors.newColor54 : AppColors.newColor54.withOpacity(0.56),
              ),
            ),
            if (suffixIcon != null) ...[
              SizedBox(
                width: 15.w,
              ),
              suffixIcon,
            ],
          ],
        ),
      ),
    );
  }

  Future<void> logoutDialog(context) async {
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
                    "Log Out",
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
                    "Are you sure you want to logout?",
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
                          Get.offAllNamed(RouterName.login);
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 25.r, vertical: 7.r),
                          decoration: BoxDecoration(
                            color: AppColors.newColor2,
                            borderRadius: BorderRadius.circular(5.r),
                          ),
                          child: Text(
                            "Logout",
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
