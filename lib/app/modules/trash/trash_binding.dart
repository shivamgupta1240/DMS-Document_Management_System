import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:document_management_system/app/modules/main/controller/bottom_nav_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TrashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
          () => TrashController(),
    );
  }
}

class TrashController extends BaseController {
  final Repository repository = Get.find(tag: (Repository).toString());
  TextEditingController searchController = TextEditingController();
  var isLoading = false.obs;
  List<String> fileList = ["All", "Images", "Word", "Excel", "PDF", "Video", "Audio"];
  String selectedFile = "All";
  String selectedProject = "Gujarat";
  List<String> projectList = ["Gujarat", "Jharkand", "Chennai", "Uttar Pradesh", "Kolkata", "Delhi"];
  final BottomNavController bottomNavController = Get.find();

  @override
  void onInit() {
    super.onInit();
  }
}
