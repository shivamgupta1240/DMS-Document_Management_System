import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => FileController(),
    );
  }
}

class FileController extends BaseController {
  final Repository repository = Get.find(tag: (Repository).toString());
  var isLoading = false.obs;

  List<String> fileTypeList = ['All', 'Images', 'Docs', 'XLS', 'PDF', 'Video', 'Audio'];

  final List<Color> primaryColors = [
    AppColors.newColor3,
    AppColors.newColor4,
    AppColors.newColor5,
    AppColors.newColor6,
    AppColors.newColor7,
    AppColors.newColor8,
  ];

  final List<Color> secondaryColors = [
    AppColors.newColor17,
    AppColors.newColor18,
    AppColors.newColor19,
    AppColors.newColor20,
    AppColors.newColor21,
    AppColors.newColor22,
  ];

  @override
  void onInit() {
    super.onInit();
  }
}
