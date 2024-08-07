import 'package:document_management_system/app/data/repository/repository.dart';
import 'package:document_management_system/app/modules/dashboard/dashboard_binding.dart';
import 'package:document_management_system/app/modules/file/file_binding.dart';
import 'package:document_management_system/app/modules/main/controller/main_controller.dart';
import 'package:document_management_system/app/modules/profile/profile_binding.dart';
import 'package:document_management_system/app/modules/project/project_binding.dart';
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
    Get.put<DashboardController>(
      DashboardController(),
      permanent: true,
    );
    Get.put<FileController>(
      FileController(),
      permanent: true,
    );
    Get.put<ProjectController>(
      ProjectController(),
      permanent: true,
    );
    Get.put<ProfileController>(
      ProfileController(),
      permanent: true,
    );
  }
}
