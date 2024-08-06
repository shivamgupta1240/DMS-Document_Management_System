import 'dart:async';
import 'package:document_management_system/app/core/base/base_controller.dart';
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:get/get.dart';

class MainController extends BaseController {
  final Repository repository = Get.find(tag: (Repository).toString());

  @override
  Future<void> onInit() async {
    super.onInit();
  }

}
