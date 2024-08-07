import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/widget/custom_nav_bar.dart';
import 'package:document_management_system/app/modules/main/controller/main_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
      // bottomNavigationBar: Stack(
      //   alignment: Alignment.topCenter,
      //   children: [
      //     Column(
      //       mainAxisSize: MainAxisSize.min,
      //       mainAxisAlignment: MainAxisAlignment.end,
      //       children: [
      //         Container(
      //           height: 50.r,
      //           width: 50.r,
      //           color: Colors.red,
      //         ),
      //         CustomBottomNavBar(),
      //       ],
      //     ),
      //     Positioned(
      //       bottom: 50,
      //       child: CircleAvatar(
      //         radius: 25.r,
      //         backgroundColor: Colors.blue,
      //         child: Icon(
      //           Icons.add,
      //           color: Colors.white,
      //         ),
      //       ),
      //     ),
      //   ],
      // ),
      floatingActionButton: Stack(
        alignment: Alignment.topCenter,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SizedBox(
                height: 50.r,
                width: 50.r,
              ),
              CustomBottomNavBar(),
            ],
          ),
          Positioned(
            bottom: 50,
            child: CircleAvatar(
              radius: 25.r,
              backgroundColor: Colors.blue,
              child: const Icon(
                Icons.add,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
