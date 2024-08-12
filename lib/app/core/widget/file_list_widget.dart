import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class FileListWidget extends StatefulWidget {
  final Color primaryColor;
  final Color secondaryColor;
  final int index;

  const FileListWidget({super.key, required this.primaryColor, required this.secondaryColor, required this.index});

  @override
  State<FileListWidget> createState() => _FileListWidgetState();
}

class _FileListWidgetState extends State<FileListWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.r),
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: AppColors.newColor0,
          borderRadius: BorderRadius.circular(8.r),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.4), //color of shadow
              spreadRadius: 1,
              blurRadius: 3,
              offset: const Offset(0, 2), // changes position of shadow
            ),
          ],
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              widget.index == 1
                  ? "assets/images/pdf.svg"
                  : widget.index == 2
                      ? "assets/images/docs.svg"
                      : "assets/images/excel.svg",
              // height: 95.r,
              // width: 92.r,
              fit: BoxFit.cover,
            ),
            SizedBox(
              width: 17.r,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 3.r,
                          vertical: 4.r,
                        ),
                        decoration: BoxDecoration(
                          color: widget.secondaryColor,
                          borderRadius: BorderRadius.circular(5.r),
                        ),
                        child: Text(
                          "Gujarat Project",
                          style: nexaTRegular.copyWith(
                            fontSize: 10.sp,
                            color: widget.primaryColor,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          // showDialogBox();
                        },
                        child: Container(
                          color: Colors.transparent,
                          padding: EdgeInsets.all(10.r),
                          child: SvgPicture.asset(
                            "assets/images/hmore.svg",
                            height: 4.r,
                            width: 18.r,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 2.r,
                  ),
                  Text(
                    "Employee Report",
                    style: nexaTXBold.copyWith(
                      fontSize: 12.sp,
                      color: AppColors.newColor1,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(
                    height: 3.r,
                  ),
                  Text(
                    "08-07-2024 | 5.8 MB",
                    style: nexaTRegular.copyWith(
                      fontSize: 9.sp,
                      color: AppColors.newColor1,
                    ),
                  ),
                  SizedBox(
                    height: 3.r,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SvgPicture.asset(
                        "assets/images/clock.svg",
                        height: 7.r,
                        width: 7.r,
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
                  SizedBox(
                    height: 5.r,
                  ),
                  Container(
                    width: Get.width,
                    height: 0.7.r,
                    color: AppColors.newColor23,
                  ),
                  SizedBox(
                    height: 3.r,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'Collaboration : ',
                        style: nexaTRegular.copyWith(
                          color: AppColors.newColor1,
                          fontSize: 11.sp,
                        ),
                      ),
                      Expanded(
                        child: SizedBox(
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
                                    height: 29.r,
                                    width: 29.r,
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 25.r,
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
                                      height: 29.r,
                                      width: 29.r,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 50.r,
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
                                      height: 29.r,
                                      width: 29.r,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 75.r,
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
                                      height: 29.r,
                                      width: 29.r,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 115.r,
                                top: 0,
                                bottom: 0,
                                child: Container(
                                  // color: Colors.red,
                                  alignment: Alignment.center,
                                  child: Text(
                                    "6+",
                                    style: nexaTBold.copyWith(
                                      color: widget.primaryColor,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
