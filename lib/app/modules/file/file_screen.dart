import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/modules/file/file_binding.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FileScreen extends BaseView<FileController> {
  @override
  Widget vBuilder(BuildContext context, controller) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                Center(child: Text("File Screen")),
              ],
            ),
          ),
          Obx(() => controller.isLoading.value
              ? const LoaderWidget()
              : const SizedBox.shrink())
        ],
      ),
    );
  }
}
