// ignore_for_file: deprecated_member_use

import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/modules/main/controller/bottom_nav_controller.dart';
import 'package:document_management_system/app/modules/main/controller/main_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

// ignore: use_key_in_widget_constructors
class CustomBottomNavBar extends StatelessWidget {
  final MainController mainController = Get.find();
  final BottomNavController bottomNavController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        height: 80.r,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(40.r),
            topRight: Radius.circular(40.r),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.4), //color of shadow
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 1), // changes position of shadow
            ),
          ],
          color: AppColors.newColor0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 3,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () {
                      mainController.selectedPage = "Dashboard";
                      bottomNavController.changeIndex(0);
                      mainController.update();
                    },
                    child: Container(
                      height: 50.r,
                      width: 70.r,
                      color: Colors.transparent,
                      child: Center(
                        child: SvgPicture.asset(
                          "${AppValues.imagePath}home.svg",
                          height: 21.02.w,
                          width: 20.15.w,
                          fit: BoxFit.cover,
                          color: bottomNavController.selectedIndex.value == 0 ? AppColors.newColor2 : AppColors.newColor13,
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      mainController.selectedPage = "Folders";
                      bottomNavController.changeIndex(1);
                      mainController.update();
                    },
                    child: Container(
                      height: 50.r,
                      width: 70.r,
                      color: Colors.transparent,
                      child: Center(
                        child: SvgPicture.asset(
                          "${AppValues.imagePath}folder.svg",
                          height: 21.50.w,
                          width: 22.79.w,
                          fit: BoxFit.cover,
                          color: bottomNavController.selectedIndex.value == 1 ? AppColors.newColor2 : AppColors.newColor13,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            Expanded(
              flex: 3,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () {
                      mainController.selectedPage = "Files";
                      bottomNavController.changeIndex(2);
                      mainController.update();
                    },
                    child: Container(
                      height: 50.r,
                      width: 70.r,
                      color: Colors.transparent,
                      child: Center(
                        child: SvgPicture.asset(
                          "${AppValues.imagePath}file.svg",
                          height: 22.93.w,
                          width: 22.93.w,
                          fit: BoxFit.cover,
                          color: bottomNavController.selectedIndex.value == 2 ? AppColors.newColor2 : AppColors.newColor13,
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      mainController.selectedPage = "Profile";
                      bottomNavController.changeIndex(3);
                      mainController.update();
                    },
                    child: Container(
                      height: 50.r,
                      width: 70.r,
                      color: Colors.transparent,
                      child: Center(
                        child: SvgPicture.asset(
                          "${AppValues.imagePath}pro.svg",
                          height: 22.w,
                          width: 26.81.w,
                          fit: BoxFit.cover,
                          color: bottomNavController.selectedIndex.value == 3 ? AppColors.newColor2 : AppColors.newColor13,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}
