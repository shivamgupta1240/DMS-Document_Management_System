import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/widget/custom_appbar.dart';
import 'package:document_management_system/app/core/widget/custom_search_widget.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/modules/file/file_binding.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.r),
                  child: const CustomAppBar(title: "Files"),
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
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.r),
                          child: CustomSearchWidget(),
                        ),
                        SizedBox(
                          height: 30.r,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.r),
                          child: Row(
                            children: [
                              Text(
                                "Project",
                                style: TextStyle(
                                  fontSize: 15.r,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(
                                width: 5.r,
                              ),
                              Icon(Icons.arrow_upward)
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 30.r,
                        ),
                        SizedBox(
                          height: 25.r,
                          // color: AppColors.red,
                          child: ListView.builder(
                            padding: EdgeInsets.symmetric(horizontal: 10.r),
                            itemCount: controller.fileTypeList.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              var data = controller.fileTypeList[index];
                              return GestureDetector(
                                onTap: () {},
                                child: Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 10.r),
                                  child: Text(
                                    data,
                                    style: TextStyle(
                                      fontSize: 15.r,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.grey,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(
                          height: 5.r,
                        ),
                        Container(
                          width: Get.width,
                          height: 1.r,
                          color: AppColors.grey,
                        ),
                        SizedBox(
                          height: 10.r,
                        ),
                        ListView.builder(
                          itemCount: 15,
                          physics: NeverScrollableScrollPhysics(),
                          padding: EdgeInsets.symmetric(horizontal: 20.r),
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: EdgeInsets.symmetric(vertical: 10.r),
                              child: Container(
                                padding: EdgeInsets.all(15.r),
                                decoration: BoxDecoration(
                                  color: AppColors.grey.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(30.r),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      Icons.picture_as_pdf,
                                    ),
                                    SizedBox(
                                      width: 20.r,
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      "SHAR Invoice Report",
                                                      style: TextStyle(
                                                        fontSize: 15.r,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      height: 5.r,
                                                    ),
                                                    Text(
                                                      "5.6 MB | 07/30/2024",
                                                      style: TextStyle(
                                                        fontSize: 12.r,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Icon(Icons.more_vert),
                                            ],
                                          ),
                                          SizedBox(
                                            height: 10.r,
                                          ),
                                          Container(
                                            height: 1.r,
                                            color: AppColors.grey,
                                          ),
                                          SizedBox(
                                            height: 10.r,
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Text(
                                                'Collaboration : ',
                                                style: TextStyle(
                                                  fontSize: 11.sp,
                                                ),
                                              ),
                                              SizedBox(
                                                width: 55.r,
                                                child: Stack(
                                                  children: [
                                                    CircleAvatar(
                                                      backgroundColor: Colors
                                                          .blue
                                                          .withOpacity(0.8),
                                                      radius: 10.r,
                                                      child: Text(
                                                        "SG",
                                                        style: TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 8.sp,
                                                        ),
                                                      ),
                                                      // child: ,
                                                    ),
                                                    Positioned(
                                                      left: 15.r,
                                                      child: CircleAvatar(
                                                        backgroundColor: Colors
                                                            .blue
                                                            .withOpacity(0.8),
                                                        radius: 10.r,
                                                        child: Text(
                                                          "SG",
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 8.sp,
                                                          ),
                                                        ),
                                                        // child: ,
                                                      ),
                                                    ),
                                                    Positioned(
                                                      left: 30.r,
                                                      child: CircleAvatar(
                                                        backgroundColor: Colors
                                                            .blue
                                                            .withOpacity(0.8),
                                                        radius: 10.r,
                                                        child: Text(
                                                          "4",
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 8.sp,
                                                          ),
                                                        ),
                                                        // child: ,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                        SizedBox(
                          height: 100.r,
                        ),
                      ],
                    ),
                  ),
                ),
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
