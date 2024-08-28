// ignore_for_file: deprecated_member_use

import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/modules/main/controller/main_controller.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class DrawerWidget extends StatefulWidget {
  const DrawerWidget({super.key});

  @override
  State<DrawerWidget> createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  final MainController mainController = Get.find();

  @override
  Widget build(BuildContext context) {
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
                                fontSize: 10.sp,
                                color: AppColors.newColor54.withOpacity(0.4),
                              ),
                            ),
                            Text(
                              "Andrew Smith",
                              style: nexaTBold.copyWith(
                                fontSize: 12.sp,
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
                    SvgPicture.asset(
                      "${AppValues.imagePath}newline.svg",
                      height: 1.r,
                      width: Get.width,
                      fit: BoxFit.cover,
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
                            fontSize: 10.sp,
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
                        "${AppValues.imagePath}home.svg",
                        height: 13.w,
                        width: 15.w,
                        fit: BoxFit.cover,
                        color: AppColors.newColor54.withOpacity(0.56),
                      ),
                      text: "Dashboard",
                      onTap: () {
                        mainController.selectedPage = "Dashboard";
                        Get.back();
                        mainController.bottomNavController.changeIndex(0);
                        mainController.update();
                        setState(() {});
                      },
                    ),
                    drawerTextWidget(
                      prefixIcon: SvgPicture.asset(
                        "${AppValues.imagePath}pro.svg",
                        height: 13.w,
                        width: 15.84.w,
                        fit: BoxFit.cover,
                        color: AppColors.newColor54.withOpacity(0.56),
                      ),
                      text: "Profile",
                      onTap: () {
                        mainController.selectedPage = "Profile";
                        Get.back();
                        mainController.bottomNavController.changeIndex(3);
                        mainController.update();
                        setState(() {});
                      },
                    ),
                    drawerTextWidget(
                      prefixIcon: SvgPicture.asset(
                        "${AppValues.imagePath}noti.svg",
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
                          color: mainController.selectedPage == "Notification" ? AppColors.newColor0 : AppColors.newColor43,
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
                        mainController.selectedPage = "Notification";
                        mainController.update();
                        setState(() {});
                        Get.back();
                        Get.toNamed(RouterName.notification);
                      },
                    ),
                    drawerTextWidget(
                      prefixIcon: SvgPicture.asset(
                        "${AppValues.imagePath}file.svg",
                        height: 15.w,
                        width: 15.w,
                        fit: BoxFit.cover,
                        color: AppColors.newColor54.withOpacity(0.56),
                      ),
                      text: "Files",
                      onTap: () {
                        mainController.selectedPage = "Files";
                        Get.back();
                        mainController.bottomNavController.changeIndex(2);
                        mainController.update();
                        setState(() {});
                      },
                    ),
                    drawerTextWidget(
                      prefixIcon: SvgPicture.asset(
                        "${AppValues.imagePath}folder.svg",
                        height: 14.w,
                        width: 14.84.w,
                        fit: BoxFit.cover,
                        color: AppColors.newColor54.withOpacity(0.56),
                      ),
                      text: "Folders",
                      onTap: () {
                        mainController.selectedPage = "Folders";
                        Get.back();
                        mainController.bottomNavController.changeIndex(1);
                        mainController.update();
                        setState(() {});
                      },
                    ),
                    drawerTextWidget(
                      prefixIcon: SvgPicture.asset(
                        "${AppValues.imagePath}privacy.svg",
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
                    SvgPicture.asset(
                      "${AppValues.imagePath}newline.svg",
                      height: 1.r,
                      width: Get.width,
                      fit: BoxFit.cover,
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
                            fontSize: 11.sp,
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
              child: GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: SvgPicture.asset(
                  "${AppValues.imagePath}pops.svg",
                  height: 18.26.w,
                  width: 18.26.w,
                  fit: BoxFit.cover,
                ),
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
          color: mainController.selectedPage == text ? AppColors.newColor43 : AppColors.newColor0,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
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
                fontSize: 11.sp,
                color: mainController.selectedPage == text ? AppColors.newColor54 : AppColors.newColor54.withOpacity(0.56),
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
