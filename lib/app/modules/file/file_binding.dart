import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:document_management_system/app/modules/main/controller/main_controller.dart';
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
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void onInit() {
    super.onInit();
  }
}
