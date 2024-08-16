import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:document_management_system/app/modules/main/controller/bottom_nav_controller.dart';
import 'package:document_management_system/app/network/exceptions/base_exception.dart';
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
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
  }

  Future<void> trashApi() async {
    isLoading.value = true;
    var data = {};
    data['user_id'] = "";

    try {
      var response = await repository.getTrashListAPI(data);
      isLoading.value = false;
      if (response.success == true) {
        update();
      } else {
        showErrorSnackBar(response.message ?? AppValues.DEFAULT_ERROR_MESSAGE);
      }
    } catch (e, s) {
      isLoading.value = false;
      if (e is BaseException) {
        showErrorSnackBar(e.message ?? AppValues.DEFAULT_ERROR_MESSAGE);
      } else {
        showErrorSnackBar(AppValues.DEFAULT_ERROR_MESSAGE);
      }
    }
  }
}
