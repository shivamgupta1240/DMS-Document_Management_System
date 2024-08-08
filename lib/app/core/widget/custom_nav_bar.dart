import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/modules/main/controller/bottom_nav_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class CustomBottomNavBar extends StatelessWidget {
  final BottomNavController bottomNavController = Get.find();

  final List<Map<String, dynamic>> _navItems = [
    {'icon': Icons.home, 'label': 'Dashboard'},
    {'icon': Icons.search, 'label': 'Files'},
    {'icon': Icons.person, 'label': 'Projects'},
    {'icon': Icons.account_circle, 'label': 'Profile'},
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Material(
        elevation: 10,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40.r),
          topRight: Radius.circular(40.r),
        ),
        child: Container(
          height: 80.r,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(40.r),
              topRight: Radius.circular(40.r),
            ),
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
                      onTap: () => bottomNavController.changeIndex(0),
                      child: Container(
                        height: 50.r,
                        width: 50.r,
                        color: Colors.transparent,
                        child: Center(
                          child: SvgPicture.asset(
                            "assets/images/home.svg",
                            height: 21.02.w,
                            width: 20.15.w,
                            fit: BoxFit.cover,
                            color: bottomNavController.selectedIndex.value == 0 ? AppColors.newColor2 : AppColors.newColor13,
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => bottomNavController.changeIndex(1),
                      child: Container(
                        height: 50.r,
                        width: 50.r,
                        color: Colors.transparent,
                        child: Center(
                          child: SvgPicture.asset(
                            "assets/images/folder.svg",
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
                      onTap: () => bottomNavController.changeIndex(2),
                      child: Container(
                        height: 50.r,
                        width: 50.r,
                        color: Colors.transparent,
                        child: Center(
                          child: SvgPicture.asset(
                            "assets/images/file.svg",
                            height: 22.93.w,
                            width: 22.93.w,
                            fit: BoxFit.cover,
                            color: bottomNavController.selectedIndex.value == 2 ? AppColors.newColor2 : AppColors.newColor13,
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => bottomNavController.changeIndex(3),
                      child: Container(
                        height: 50.r,
                        width: 50.r,
                        color: Colors.transparent,
                        child: Center(
                          child: SvgPicture.asset(
                            "assets/images/pro.svg",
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
        ),
      );
    });
  }
}
