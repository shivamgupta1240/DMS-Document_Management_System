
import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:document_management_system/app/modules/main/controller/main_controller.dart';
import 'package:get/get.dart';

class InitialBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Repository>(
      () => Repository(),
      tag: (Repository).toString(),
    );
    Get.put<MainController>(
      MainController(),
      permanent: true,
    );
  }
}
