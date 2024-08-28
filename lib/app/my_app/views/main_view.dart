import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/core/widget/custom_nav_bar.dart';
import 'package:document_management_system/app/modules/main/controller/main_controller.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

// ignore: use_key_in_widget_constructors
class MainView extends BaseView<MainController> {
  @override
  Widget vBuilder(BuildContext context, controller) {
    bool keyboardIsOpened = MediaQuery.of(context).viewInsets.bottom != 0.0;
    return Scaffold(
      body: Obx(() {
        return IndexedStack(
          index: controller.bottomNavController.selectedIndex.value,
          children: controller.pages,
        );
      }),
      bottomNavigationBar: keyboardIsOpened ? const SizedBox.shrink() : CustomBottomNavBar(),
      floatingActionButton: keyboardIsOpened
          ? const SizedBox.shrink()
          : GestureDetector(
              onTap: () {
                FocusManager.instance.primaryFocus?.unfocus();
                showUploadOptions(context);
              },
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SvgPicture.asset(
                    "${AppValues.imagePath}cir.svg",
                    height: 82.r,
                    width: 82.r,
                  ),
                  SvgPicture.asset(
                    "${AppValues.imagePath}add.svg",
                    height: 29.02.r,
                    width: 29.02.r,
                  ),
                ],
              ),
            ),
      // floatingActionButton: Stack(
      //   alignment: Alignment.topCenter,
      //   children: [
      //     Column(
      //       mainAxisAlignment: MainAxisAlignment.end,
      //       children: [
      //         SizedBox(
      //           height: 50.r,
      //           width: 50.r,
      //         ),
      //         CustomBottomNavBar(),
      //       ],
      //     ),
      //     Positioned(
      //       bottom: 50,
      //       child: CircleAvatar(
      //         radius: 25.r,
      //         backgroundColor: Colors.blue,
      //         child: const Icon(
      //           Icons.add,
      //           color: Colors.white,
      //         ),
      //       ),
      //     ),
      //   ],
      // ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  showUploadOptions(context) {
    return showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return Wrap(
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.newColor0,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40.r),
                  topRight: Radius.circular(40.r),
                ),
              ),
              padding: EdgeInsets.symmetric(horizontal: 34.r),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  SizedBox(
                    height: 15.r,
                  ),
                  SvgPicture.asset(
                    "${AppValues.imagePath}line.svg",
                    height: 5.r,
                    width: 78.r,
                    fit: BoxFit.cover,
                  ),
                  SizedBox(
                    height: 24.r,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8.r),
                          child: GestureDetector(
                            onTap: () {
                              Get.back();
                              Get.toNamed(RouterName.upload, arguments: ['Image']);
                            },
                            child: SvgPicture.asset(
                              "${AppValues.imagePath}imgf.svg",
                              height: 56.r,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 24.r,
                      ),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8.r),
                          child: GestureDetector(
                            onTap: () {
                              Get.back();
                              Get.toNamed(RouterName.upload, arguments: ['Word']);
                            },
                            child: SvgPicture.asset(
                              "${AppValues.imagePath}wordf.svg",
                              height: 56.r,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 16.r,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8.r),
                          child: GestureDetector(
                            onTap: () {
                              Get.back();
                              Get.toNamed(RouterName.upload, arguments: ['Excel']);
                            },
                            child: SvgPicture.asset(
                              "${AppValues.imagePath}excelf.svg",
                              height: 56.r,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 24.r,
                      ),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8.r),
                          child: GestureDetector(
                            onTap: () {
                              Get.back();
                              Get.toNamed(RouterName.upload, arguments: ['Pdf']);
                            },
                            child: SvgPicture.asset(
                              "${AppValues.imagePath}pdff.svg",
                              height: 56.r,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 16.r,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8.r),
                          child: GestureDetector(
                            onTap: () {
                              Get.back();
                              Get.toNamed(RouterName.upload, arguments: ['Video']);
                            },
                            child: SvgPicture.asset(
                              "${AppValues.imagePath}vidf.svg",
                              height: 56.r,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 24.r,
                      ),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8.r),
                          child: GestureDetector(
                            onTap: () {
                              Get.back();
                              Get.toNamed(RouterName.upload, arguments: ['Audio']);
                            },
                            child: SvgPicture.asset(
                              "${AppValues.imagePath}audf.svg",
                              height: 56.r,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 36.r,
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
