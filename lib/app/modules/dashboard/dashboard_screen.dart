import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/widget/custom_search_widget.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/core/widget/project_grid_widget.dart';
import 'package:document_management_system/app/modules/dashboard/dashboard_binding.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class DashboardScreen extends BaseView<DashboardController> {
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
                            "SHARe Docs",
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
                            height: 30.r,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Recent Document",
                                style: TextStyle(
                                  fontSize: 15.r,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(
                                height: 10.r,
                              ),
                              Container(
                                // color: Colors.red,
                                height: Get.height,
                                child: GridView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    childAspectRatio: 0.7,
                                    crossAxisSpacing: 25.r,
                                    mainAxisSpacing: 25.r,
                                  ),
                                  itemCount: 4,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    return Container(
                                      decoration: BoxDecoration(
                                        color: Colors.grey.withOpacity(0.1),
                                        borderRadius:
                                            BorderRadius.circular(30.r),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 20.r),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    "30/07/2024 Invoice Report",
                                                    style: TextStyle(
                                                        fontSize: 11.sp),
                                                  ),
                                                ),
                                                Icon(
                                                  Icons.more_vert,
                                                  color: Colors.black,
                                                ),
                                              ],
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 20.r),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Icon(Icons.picture_as_pdf),
                                                    SizedBox(
                                                      width: 10.r,
                                                    ),
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          'Gujarat Project',
                                                          style: TextStyle(
                                                              fontSize: 10.sp,
                                                              color:
                                                                  Colors.black),
                                                        ),
                                                        Text(
                                                          'Updating 1 Min ago',
                                                          style: TextStyle(
                                                              fontSize: 9.sp,
                                                              color:
                                                                  Colors.black),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 10.r,
                                                ),
                                                Image.network(
                                                  "https://freelineeng.ae/wp-content/uploads/2022/06/asian-two-business-man-construction-engineers-supervising-progress-construction-project-construction-site.jpg",
                                                  height: 80.r,
                                                  width: Get.width,
                                                  fit: BoxFit.cover,
                                                ),
                                              ],
                                            ),
                                          ),
                                          Container(
                                            height: 1.r,
                                            color:
                                                Colors.black.withOpacity(0.3),
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                'Collaboration : ',
                                                style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 9.sp,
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
                                          )
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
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
