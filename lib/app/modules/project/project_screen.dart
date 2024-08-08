import 'dart:ui';

import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/core/widget/custom_appbar.dart';
import 'package:document_management_system/app/core/widget/custom_search_widget.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/core/widget/project_grid_widget.dart';
import 'package:document_management_system/app/modules/project/project_binding.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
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
              padding: EdgeInsets.symmetric(horizontal: 34.r),
              child: Column(
                children: [
                  const CustomAppBar(title: "Projects"),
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
                          const CustomSearchWidget(),
                          SizedBox(
                            height: 30.r,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                "Project",
                                style: TextStyle(
                                  fontSize: 15.r,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.newColor1,
                                ),
                              ),
                              SizedBox(
                                width: 15.r,
                              ),
                              SvgPicture.asset(
                                "assets/images/arrow.svg",
                                height: 18.r,
                                width: 18.r,
                                fit: BoxFit.cover,
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 25.r,
                          ),
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 173.r / 198.r,
                              crossAxisSpacing: 12.r,
                              mainAxisSpacing: 12.r,
                            ),
                            itemCount: 10,
                            itemBuilder: (BuildContext context, int index) {
                              final primaryColor = controller.primaryColors[index % controller.primaryColors.length];
                              final secondaryColor = controller.secondaryColors[index % controller.secondaryColors.length];
                              final ternaryColor = controller.ternaryColors[index % controller.ternaryColors.length];
                              return ProjectGridWidget(
                                primaryColor: primaryColor,
                                secondaryColor: secondaryColor,
                                ternaryColor: ternaryColor,
                                index: index,
                              );
                            },
                          ),
                          SizedBox(
                            height: 70.r,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Obx(() => controller.isLoading.value ? const LoaderWidget() : const SizedBox.shrink())
        ],
      ),
    );
  }
}
