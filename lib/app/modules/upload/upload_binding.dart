import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:otp_pin_field/otp_pin_field.dart';

class UploadBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => UploadController(),
    );
  }
}

class UploadController extends BaseController {
  final Repository repository = Get.find(tag: (Repository).toString());
  var isLoading = false.obs;
  List<String> fileList = ["All", "Images", "Word", "Excel", "PDF", "Video", "Audio"];
  String selectedFile = "All";
  TextEditingController fileNameController = TextEditingController();
  TextEditingController projectNameController = TextEditingController();
  FocusNode fileNameFocusNode = FocusNode();
  FocusNode projectNameFocusNode = FocusNode();
  bool isFileNameSelected = false;
  bool isProjectNameSelected = false;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void dispose() {
    super.dispose();
    fileNameController.dispose();
    fileNameFocusNode.dispose();
    projectNameController.dispose();
    projectNameFocusNode.dispose();
  }

  checkValidation() {
    if (fileNameController.text.trim().isEmpty) {
      showErrorSnackBar("Please Enter File Name");
    } else if (projectNameController.text.trim().isEmpty) {
      showErrorSnackBar("Please Enter Project Name");
    } else {
      // upload API
    }
  }
}
