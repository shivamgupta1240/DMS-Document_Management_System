// ignore_for_file: unnecessary_overrides

import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:document_management_system/app/modules/main/controller/bottom_nav_controller.dart';
import 'package:document_management_system/app/modules/main/controller/main_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => DashboardController(),
    );
  }
}

class DashboardController extends BaseController {
  final MainController mainController = Get.find();
  final Repository repository = Get.find(tag: (Repository).toString());
  var isLoading = false.obs;
  final BottomNavController bottomNavController = Get.find();
  String selectedProject = "Gujarat";
  List<String> projectList = ["Gujarat", "Jharkand", "Chennai", "Uttar Pradesh", "Kolkata", "Delhi"];
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();


  @override
  void onInit() {
    super.onInit();
  }
}
