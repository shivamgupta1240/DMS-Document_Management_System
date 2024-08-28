import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:document_management_system/app/modules/main/controller/bottom_nav_controller.dart';
import 'package:document_management_system/app/network/exceptions/base_exception.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SharedWithMeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
          () => SharedWithMeController(),
    );
  }
}

class SharedWithMeController extends BaseController {
  final Repository repository = Get.find(tag: (Repository).toString());
  TextEditingController searchController = TextEditingController();
  var isLoading = false.obs;
  String selectedProject = "Gujarat";
  List<String> projectList = ["Gujarat", "Jharkand", "Chennai", "Uttar Pradesh", "Kolkata", "Delhi"];
  final BottomNavController bottomNavController = Get.find();

  @override
  // ignore: unnecessary_overrides
  void onInit() {
    super.onInit();
  }

  Future<void> sharedWithMeApi() async {
    isLoading.value = true;
    var data = {};
    data['user_id'] = "";

    try {
      var response = await repository.getSharedWithMeAPI(data);
      isLoading.value = false;
      if (response.success == true) {
        update();
      } else {
        showErrorSnackBar(response.message ?? AppValues.DEFAULT_ERROR_MESSAGE);
      }
    // ignore: unused_catch_stack
    } catch (e, s) {
      isLoading.value = false;
      if (e is BaseException) {
        showErrorSnackBar(e.message);
      } else {
        showErrorSnackBar(AppValues.DEFAULT_ERROR_MESSAGE);
      }
    }
  }
}
