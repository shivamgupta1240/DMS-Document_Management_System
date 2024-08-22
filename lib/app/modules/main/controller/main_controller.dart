import 'dart:async';
import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:document_management_system/app/modules/dashboard/dashboard_screen.dart';
import 'package:document_management_system/app/modules/file/file_screen.dart';
import 'package:document_management_system/app/modules/main/controller/bottom_nav_controller.dart';
import 'package:document_management_system/app/modules/profile/profile_screen.dart';
import 'package:document_management_system/app/modules/project/project_screen.dart';
import 'package:get/get.dart';

import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:otp_pin_field/otp_pin_field.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => MainController(),
    );
  }
}

class MainController extends BaseController {
  final Repository repository = Get.find(tag: (Repository).toString());
  var isLoading = false.obs;
  final BottomNavController bottomNavController =
      Get.put(BottomNavController());
  String selectedPage = "Dashboard";

  final List<Widget> pages = [
    DashboardScreen(),
    ProjectScreen(),
    FileScreen(),
    ProfileScreen(),
  ];

  @override
  void onInit() {
    super.onInit();
  }
}
