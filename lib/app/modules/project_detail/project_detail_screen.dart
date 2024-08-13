import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/core/widget/custom_appbar.dart';
import 'package:document_management_system/app/core/widget/file_list_widget.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/modules/project_detail/project_detail_binding.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class ProjectDetailScreen extends BaseView<ProjectDetailController> {
  @override
  Widget vBuilder(BuildContext context, controller) {
    return Scaffold(
      backgroundColor: AppColors.newColor0,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 34.r),
                  child: const CustomAppBar(title: "Gujarat Project", isBaseScreen: false),
                ),
                SizedBox(
                  height: 15.r,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 15.r,
                        ),
                        Container(
                          width: Get.width,
                          margin: EdgeInsets.symmetric(horizontal: 34.r),
                          padding: EdgeInsets.all(20.r),
                          decoration: BoxDecoration(
                            color: AppColors.newColor53,
                            borderRadius: BorderRadius.circular(11.r),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Mining Project",
                                style: nexaTXBold.copyWith(
                                  fontSize: 20.sp,
                                  color: AppColors.newColor1,
                                ),
                              ),
                              SizedBox(
                                height: 5.h,
                              ),
                              Text(
                                "Wednesday 30 Nov , 2024",
                                style: nexaTRegular.copyWith(
                                  fontSize: 13.sp,
                                  color: AppColors.newColor1,
                                ),
                              ),
                              SizedBox(
                                height: 15.h,
                              ),
                              SizedBox(
                                width: Get.width,
                                child: Stack(
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        color: AppColors.newColor0,
                                        borderRadius: BorderRadius.circular(100.r),
                                      ),
                                      padding: EdgeInsets.all(3.r),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(100.r),
                                        child: Image.network(
                                          "https://www.profilebakery.com/wp-content/uploads/2023/04/LINKEDIN-Profile-Picture-AI.jpg",
                                          fit: BoxFit.cover,
                                          height: 39.r,
                                          width: 39.r,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 35.r,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: AppColors.newColor0,
                                          borderRadius: BorderRadius.circular(100.r),
                                        ),
                                        padding: EdgeInsets.all(3.r),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(100.r),
                                          child: Image.network(
                                            "https://www.profilebakery.com/wp-content/uploads/2023/04/LINKEDIN-Profile-Picture-AI.jpg",
                                            fit: BoxFit.cover,
                                            height: 39.r,
                                            width: 39.r,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 70.r,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: AppColors.newColor0,
                                          borderRadius: BorderRadius.circular(100.r),
                                        ),
                                        padding: EdgeInsets.all(3.r),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(100.r),
                                          child: Image.network(
                                            "https://www.profilebakery.com/wp-content/uploads/2023/04/LINKEDIN-Profile-Picture-AI.jpg",
                                            fit: BoxFit.cover,
                                            height: 39.r,
                                            width: 39.r,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 105.r,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: AppColors.newColor0,
                                          borderRadius: BorderRadius.circular(100.r),
                                        ),
                                        padding: EdgeInsets.all(3.r),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(100.r),
                                          child: Image.network(
                                            "https://www.profilebakery.com/wp-content/uploads/2023/04/LINKEDIN-Profile-Picture-AI.jpg",
                                            fit: BoxFit.cover,
                                            height: 39.r,
                                            width: 39.r,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 135.r,
                                      top: 0,
                                      bottom: 0,
                                      child: Container(
                                        height: 39.r,
                                        width: 39.r,
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: AppColors.newColor73,
                                        ),
                                        alignment: Alignment.center,
                                        child: Text(
                                          "6+",
                                          style: nexaTXBold.copyWith(
                                            color: AppColors.newColor74,
                                            fontSize: 12.sp,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 26.r,
                        ),
                        Container(
                          width: Get.width,
                          margin: EdgeInsets.symmetric(horizontal: 34.r),
                          padding: EdgeInsets.symmetric(horizontal: 20.r, vertical: 14.r),
                          decoration: BoxDecoration(
                            color: AppColors.newColor0,
                            borderRadius: BorderRadius.circular(11.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.4), //color of shadow
                                spreadRadius: 1,
                                blurRadius: 3,
                                offset: const Offset(0, 2), // changes position of shadow
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Mining Project",
                                style: nexaTBold.copyWith(
                                  fontSize: 17.sp,
                                  color: AppColors.newColor1,
                                ),
                              ),
                              SizedBox(
                                height: 5.h,
                              ),
                              Text(
                                "Lorem ipsum dolor sit amet, consectetur adipiscing elit ipsum dolor sit amet, consectetur adipiscing dolor sit amet, consectetur adipiscing elit Lorem ipsum dolor sit ame consectetur adipiscing elitt.",
                                style: nexaTRegular.copyWith(
                                  fontSize: 12.sp,
                                  color: AppColors.newColor75,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 23.r,
                        ),
                        Container(
                          width: Get.width,
                          margin: EdgeInsets.symmetric(horizontal: 34.r),
                          padding: EdgeInsets.symmetric(horizontal: 18.r, vertical: 14.r),
                          decoration: BoxDecoration(
                            color: AppColors.newColor0,
                            borderRadius: BorderRadius.circular(11.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.4), //color of shadow
                                spreadRadius: 1,
                                blurRadius: 3,
                                offset: const Offset(0, 2), // changes position of shadow
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Member Roles",
                                style: nexaTBold.copyWith(
                                  fontSize: 17.sp,
                                  color: AppColors.newColor1,
                                ),
                              ),
                              SizedBox(
                                height: 16.h,
                              ),
                              GridView.builder(
                                shrinkWrap: true,
                                padding: EdgeInsets.symmetric(horizontal: 4.r),
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  childAspectRatio: 146.r / 42.r,
                                  crossAxisSpacing: 20.r,
                                  mainAxisSpacing: 20.r,
                                ),
                                itemCount: 4,
                                itemBuilder: (BuildContext context, int index) {
                                  if (index == 3) {
                                    return GestureDetector(
                                      onTap: () {},
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset(
                                            "assets/images/addAcc.svg",
                                            fit: BoxFit.cover,
                                            height: 42.r,
                                            width: 42.r,
                                          ),
                                          SizedBox(
                                            width: 12.r,
                                          ),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                "Add member",
                                                style: nexaTBold.copyWith(
                                                  color: AppColors.newColor76,
                                                  fontSize: 13.sp,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    );
                                  }
                                  return GestureDetector(
                                    onTap: () {},
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(100.r),
                                          child: Image.network(
                                            "https://www.profilebakery.com/wp-content/uploads/2023/04/LINKEDIN-Profile-Picture-AI.jpg",
                                            fit: BoxFit.cover,
                                            height: 42.r,
                                            width: 42.r,
                                          ),
                                        ),
                                        SizedBox(
                                          width: 12.r,
                                        ),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "Jerome Bell",
                                              style: nexaTBold.copyWith(
                                                color: AppColors.newColor76,
                                                fontSize: 13.sp,
                                              ),
                                            ),
                                            Text(
                                              "Architecture",
                                              style: nexaTRegular.copyWith(
                                                color: AppColors.newColor77,
                                                fontSize: 11.sp,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Container(
                          width: Get.width,
                          margin: EdgeInsets.symmetric(horizontal: 34.r),
                          padding: EdgeInsets.symmetric(horizontal: 19.r, vertical: 14.r),
                          decoration: BoxDecoration(
                            color: AppColors.newColor0,
                            borderRadius: BorderRadius.circular(11.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.4), //color of shadow
                                spreadRadius: 1,
                                blurRadius: 3,
                                offset: const Offset(0, 2), // changes position of shadow
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "List of Document",
                                style: nexaTBold.copyWith(
                                  fontSize: 17.sp,
                                  color: AppColors.newColor1,
                                ),
                              ),
                              SizedBox(
                                height: 16.h,
                              ),
                              ListView.builder(
                                shrinkWrap: true,
                                padding: EdgeInsets.symmetric(horizontal: 5.r),
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: 4,
                                itemBuilder: (BuildContext context, int index) {
                                  if (index == 3) {
                                    return Padding(
                                      padding: EdgeInsets.symmetric(vertical: 20.r),
                                      child: GestureDetector(
                                        onTap: () {},
                                        child: Container(
                                          width: Get.width,
                                          decoration: BoxDecoration(
                                            color: AppColors.newColor79,
                                            borderRadius: BorderRadius.circular(8.r),
                                          ),
                                          child: DottedBorder(
                                            padding: EdgeInsets.symmetric(vertical: 31.r),
                                            color: AppColors.newColor78,
                                            radius: Radius.circular(8.r),
                                            borderType: BorderType.RRect,
                                            dashPattern: [5, 5],
                                            strokeWidth: 1.r,
                                            child: Center(
                                              child: RichText(
                                                text: TextSpan(
                                                  text: 'Choose a file ',
                                                  style: nexaTXBold.copyWith(
                                                    color: AppColors.newColor76,
                                                    fontSize: 12.sp,
                                                  ),
                                                  children: <TextSpan>[
                                                    TextSpan(
                                                      text: 'or drag it here ',
                                                      style: nexaTRegular.copyWith(
                                                        color: AppColors.newColor77,
                                                        fontSize: 12.sp,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  }
                                  return Column(
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.symmetric(vertical: 12.r),
                                        child: GestureDetector(
                                          onTap: () {},
                                          child: Row(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              SvgPicture.asset(
                                                index == 0
                                                    ? "assets/images/xdoc.svg"
                                                    : index == 1
                                                        ? "assets/images/jdoc.svg"
                                                        : "assets/images/csdoc.svg",
                                                fit: BoxFit.cover,
                                                height: 42.r,
                                                width: 32.r,
                                              ),
                                              SizedBox(
                                                width: 12.r,
                                              ),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      index == 0
                                                          ? "Data-structures.xls"
                                                          : index == 1
                                                              ? "Team-Photos.jpg"
                                                              : "Contact-data.csv",
                                                      style: nexaTBold.copyWith(
                                                        color: AppColors.newColor45,
                                                        fontSize: 13.sp,
                                                      ),
                                                    ),
                                                    Text(
                                                      "08-07-2024 | 5.8 MB",
                                                      style: nexaTRegular.copyWith(
                                                        color: AppColors.newColor1,
                                                        fontSize: 9.sp,
                                                      ),
                                                    ),
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      children: [
                                                        SvgPicture.asset(
                                                          "assets/images/clock.svg",
                                                          height: 7.w,
                                                          width: 7.w,
                                                          fit: BoxFit.cover,
                                                        ),
                                                        SizedBox(
                                                          width: 3.r,
                                                        ),
                                                        Text(
                                                          "Updating 15min ago",
                                                          style: nexaTRegular.copyWith(
                                                            fontSize: 8.sp,
                                                            color: AppColors.newColor12,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              GestureDetector(
                                                onTap: () {},
                                                child: Container(
                                                  color: Colors.transparent,
                                                  padding: EdgeInsets.all(15.r),
                                                  child: SvgPicture.asset(
                                                    "assets/images/more.svg",
                                                    height: 18.r,
                                                    width: 4.r,
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      SvgPicture.asset(
                                        "assets/images/newline.svg",
                                        height: 2.r,
                                        width: Get.width,
                                        fit: BoxFit.cover,
                                      ),
                                    ],
                                  );
                                },
                              ),
                              SizedBox(
                                height: 10.h,
                              ),
                            ],
                          ),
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
          Obx(() => controller.isLoading.value ? const LoaderWidget() : const SizedBox.shrink())
        ],
      ),
    );
  }
}
