import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/widget/custom_nav_bar.dart';
import 'package:document_management_system/app/modules/main/controller/main_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class MainView extends BaseView<MainController> {
  @override
  Widget vBuilder(BuildContext context, controller) {
    return Scaffold(
      body: Obx(() {
        return IndexedStack(
          index: controller.bottomNavController.selectedIndex.value,
          children: controller.pages,
        );
      }),
      bottomNavigationBar: CustomBottomNavBar(),
      floatingActionButton: GestureDetector(
        onTap: () {},
        child: Stack(
          alignment: Alignment.center,
          children: [
            SvgPicture.asset(
              "assets/images/cir.svg",
              height: 82.r,
              width: 82.r,
            ),
            SvgPicture.asset(
              "assets/images/add.svg",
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
}
