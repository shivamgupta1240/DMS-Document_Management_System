import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/core/widget/custom_appbar.dart';
import 'package:document_management_system/app/core/widget/drawer_widget.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/modules/profile/profile_binding.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

// ignore: use_key_in_widget_constructors
class ProfileScreen extends BaseView<ProfileController> {
  @override
  Widget vBuilder(BuildContext context, controller) {
    return Scaffold(
      drawer: drawerWidget(context),
      key: controller.scaffoldKey,
      backgroundColor: AppColors.newColor0,
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 34.r),
              child: Column(
                children: [
                  CustomAppBar(
                    title: "Profile",
                    prefixWidget: Container(
                      height: 49.78.r,
                      width: 49.78.r,
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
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
                    ),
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
                            height: 45.r,
                          ),
                          Stack(
                            alignment: Alignment.topRight,
                            children: [
                              Container(
                                padding: EdgeInsets.all(18.r),
                                decoration: BoxDecoration(
                                  color: AppColors.newColor2,
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                                child: Row(
                                  children: [
                                    Stack(
                                      alignment: Alignment.topRight,
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(10.r),
                                          child: Image.network(
                                            "https://www.profilebakery.com/wp-content/uploads/2023/04/LINKEDIN-Profile-Picture-AI.jpg",
                                            fit: BoxFit.cover,
                                            height: 105.r,
                                            width: 105.r,
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.only(top: 5.r, right: 5.r),
                                          child: GestureDetector(
                                            onTap: () {
                                              Get.toNamed(RouterName.editProfile);
                                            },
                                            child: SvgPicture.asset(
                                              "${AppValues.imagePath}cam.svg",
                                              height: 24.r,
                                              width: 24.r,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      width: 18.r,
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "John Doe",
                                            style: nexaTBold.copyWith(
                                              fontSize: 15.sp,
                                              color: AppColors.newColor0,
                                            ),
                                          ),
                                          SizedBox(
                                            height: 5.r,
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              SvgPicture.asset(
                                                "${AppValues.imagePath}contact.svg",
                                                height: 18.r,
                                                width: 18.r,
                                                fit: BoxFit.cover,
                                              ),
                                              SizedBox(
                                                width: 12.r,
                                              ),
                                              Text(
                                                "+91 8954763732",
                                                style: nexaTRegular.copyWith(
                                                  fontSize: 10.sp,
                                                  color: AppColors.newColor0,
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(
                                            height: 5.r,
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              SvgPicture.asset(
                                                "${AppValues.imagePath}mail.svg",
                                                height: 18.r,
                                                width: 18.r,
                                                fit: BoxFit.cover,
                                              ),
                                              SizedBox(
                                                width: 12.r,
                                              ),
                                              Text(
                                                "moni122@gmail.com",
                                                style: nexaTRegular.copyWith(
                                                  fontSize: 10.sp,
                                                  color: AppColors.newColor0,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.all(11.r),
                                child: GestureDetector(
                                  onTap: () {
                                    Get.toNamed(RouterName.editProfile);
                                  },
                                  child: SvgPicture.asset(
                                    "${AppValues.imagePath}edit.svg",
                                    height: 33.r,
                                    width: 33.r,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 35.r,
                          ),
                          Text(
                            "Settings",
                            style: nexaTXBold.copyWith(
                              fontSize: 18.sp,
                              color: AppColors.newColor1,
                            ),
                          ),
                          SizedBox(
                            height: 34.r,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    Get.toNamed(RouterName.myFavorite);
                                  },
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(20.r),
                                    child: SvgPicture.asset(
                                      "${AppValues.imagePath}fav.svg",
                                      fit: BoxFit.cover,
                                      width: 165.w,
                                      height: 157.w,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 20.r,
                              ),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    Get.toNamed(RouterName.myUploads);
                                  },
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(20.r),
                                    child: SvgPicture.asset(
                                      "${AppValues.imagePath}up.svg",
                                      fit: BoxFit.cover,
                                      width: 165.w,
                                      height: 157.w,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 20.r,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    Get.toNamed(RouterName.sharedWithMe);
                                  },
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(20.r),
                                    child: Image.asset(
                                      "${AppValues.imagePath}share.png",
                                      width: 165.w,
                                      height: 157.w,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 20.r,
                              ),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    Get.toNamed(RouterName.trash);
                                  },
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(20.r),
                                    child: SvgPicture.asset(
                                      "${AppValues.imagePath}trash.svg",
                                      fit: BoxFit.cover,
                                      width: 165.w,
                                      height: 157.w,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 20.r,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    Get.toNamed(RouterName.changePassword);
                                  },
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(20.r),
                                    child: SvgPicture.asset(
                                      "${AppValues.imagePath}forPas.svg",
                                      fit: BoxFit.cover,
                                      width: 165.w,
                                      height: 157.w,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 20.r,
                              ),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    logoutDialog(context);
                                  },
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(20.r),
                                    child: SvgPicture.asset(
                                      "${AppValues.imagePath}logout.svg",
                                      fit: BoxFit.cover,
                                      width: 165.w,
                                      height: 157.w,
                                    ),
                                  ),
                                ),
                              ),
                            ],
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

  drawerWidget(BuildContext context) {
    return const DrawerWidget();
  }
}
