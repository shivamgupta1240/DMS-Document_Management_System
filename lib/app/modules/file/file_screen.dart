import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/core/widget/custom_appbar.dart';
import 'package:document_management_system/app/core/widget/custom_search_widget.dart';
import 'package:document_management_system/app/core/widget/drawer_widget.dart';
import 'package:document_management_system/app/core/widget/file_list_widget.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/modules/file/file_binding.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class FileScreen extends BaseView<FileController> {
  @override
  Widget vBuilder(BuildContext context, controller) {
    return Scaffold(
      drawer: drawerWidget(context),
      key: controller.scaffoldKey,
      backgroundColor: AppColors.newColor0,
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 0.r),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 34.r),
                    child: CustomAppBar(
                      title: "Files",
                      prefixWidget: Container(
                        height: 49.78.r,
                        width: 49.78.r,
                        alignment: Alignment.centerLeft,
                        child: GestureDetector(
                          onTap: () {
                            FocusManager.instance.primaryFocus?.unfocus();
                            controller.scaffoldKey.currentState?.openDrawer();
                          },
                          child: Container(
                            color: Colors.transparent,
                            padding: EdgeInsets.all(15.r),
                            child: SvgPicture.asset(
                              "${AppValues.imagePath}more.svg",
                              height: 18.r,
                              width: 4.r,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20.r,
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(
                            height: 22.r,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 34.r),
                            child: CustomSearchWidget(),
                          ),
                          SizedBox(
                            height: 30.r,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 34.r),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "File",
                                  style: nexaTRegular.copyWith(
                                    fontSize: 20.sp,
                                    color: AppColors.newColor1,
                                  ),
                                ),
                                SizedBox(
                                  width: 15.r,
                                ),
                                SvgPicture.asset(
                                  "${AppValues.imagePath}arrow.svg",
                                  height: 18.r,
                                  width: 18.r,
                                  fit: BoxFit.cover,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 24.r,
                          ),
                          ListView.builder(
                            itemCount: 10,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.symmetric(horizontal: 34.r),
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              final primaryColor = AppColors.primaryColors[index % AppColors.primaryColors.length];
                              final secondaryColor = AppColors.secondaryColors[index % AppColors.secondaryColors.length];
                              final shareColor = AppColors.shareColors[index % AppColors.shareColors.length];
                              final shareTextColor = AppColors.shareTextColors[index % AppColors.shareTextColors.length];
                              return FileListWidget(
                                primaryColor: primaryColor,
                                secondaryColor: secondaryColor,
                                index: index,
                                shareColor: shareColor,
                                shareTextColor: shareTextColor,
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

  drawerWidget(BuildContext context) {
    return const DrawerWidget();
  }
}
