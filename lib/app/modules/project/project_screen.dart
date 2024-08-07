import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/widget/custom_search_widget.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/core/widget/project_grid_widget.dart';
import 'package:document_management_system/app/modules/project/project_binding.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ProjectScreen extends BaseView<ProjectController> {
  @override
  Widget vBuilder(BuildContext context, controller) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.r),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.menu,
                            color: Colors.blue,
                          ),
                          SizedBox(
                            width: 15.r,
                          ),
                          Text(
                            "Projects",
                            style: TextStyle(
                              fontSize: 20.r,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.notifications,
                          ),
                          SizedBox(
                            width: 15.r,
                          ),
                          Icon(
                            Icons.more_vert,
                          ),
                        ],
                      )
                    ],
                  ),
                  SizedBox(
                    height: 15.r,
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(
                            height: 15.r,
                          ),
                          CustomSearchWidget(),
                          SizedBox(
                            height: 30.r,
                          ),
                          ProjectGridWidget(),
                          SizedBox(
                            height: 60.r,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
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
