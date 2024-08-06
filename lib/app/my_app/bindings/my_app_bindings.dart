import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:document_management_system/app/modules/theme/theme_controller.dart';
import 'package:get/get.dart';

class MyAppBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ThemeController>(
      () => ThemeController(),
    );
    Get.lazyPut<Repository>(
      () => Repository(),
      tag: (Repository).toString(),
      fenix: true,
    );
  }
}
