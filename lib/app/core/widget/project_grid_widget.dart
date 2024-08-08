import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ProjectGridWidget extends StatefulWidget {
  final Color primaryColor;
  final Color secondaryColor;
  final Color ternaryColor;
  final int index;

  const ProjectGridWidget({
    super.key,
    required this.primaryColor,
    required this.secondaryColor,
    required this.ternaryColor,
    required this.index,
  });

  @override
  State<ProjectGridWidget> createState() => _ProjectGridWidgetState();
}

class _ProjectGridWidgetState extends State<ProjectGridWidget> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.all(19.r),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15.r),
            color: widget.secondaryColor,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                "Gujarat\nProject",
                style: nexaTBold.copyWith(
                  fontSize: 18.sp,
                  color: AppColors.newColor24,
                ),
                maxLines: 2,
              ),
              SizedBox(
                height: 13.r,
              ),
              Text(
                "45 DOCS",
                style: nexaTBold.copyWith(
                  fontSize: 15.sp,
                  color: widget.primaryColor,
                ),
              ),
              SizedBox(
                height: 13.r,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Collaboration : ',
                    style: nexaTRegular.copyWith(
                      color: AppColors.newColor1,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 7.r,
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
                ],
              ),
            ],
          ),
        ),
        Positioned(
          top: -45,
          right: -10,
          child: Text(
            // cjkdh
            widget.index == 1
                ? "C"
                : widget.index == 2
                    ? "J"
                    : widget.index == 3
                        ? "D"
                        : widget.index == 4
                            ? "H"
                            : widget.index == 5
                                ? "K"
                                : "G",
            style: nexaTXBold.copyWith(
              fontSize: 130.sp,
              color: widget.ternaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
