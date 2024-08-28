import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class CustomAppBar extends StatefulWidget {
  final String title;
  final Widget? prefixWidget;
  final bool? hideNotification;

  const CustomAppBar({
    super.key,
    required this.title,
    this.prefixWidget,
    this.hideNotification = false,
  });

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();
}

class _CustomAppBarState extends State<CustomAppBar> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (widget.prefixWidget != null) ...[
              widget.prefixWidget!
            ] else ...[
              GestureDetector(
                onTap: () {
                  FocusManager.instance.primaryFocus?.unfocus();
                  Get.back();
                },
                child: SvgPicture.asset(
                  "${AppValues.imagePath}back.svg",
                  height: 49.78.r,
                  width: 49.78.r,
                  fit: BoxFit.cover,
                ),
              )
            ],
            Text(
              widget.title,
              style: nexaTRegular.copyWith(
                fontSize: 20.sp,
                color: AppColors.newColor1,
              ),
            ),
            widget.hideNotification == false
                ? GestureDetector(
                    onTap: () {
                      FocusManager.instance.primaryFocus?.unfocus();
                      Get.toNamed(RouterName.notification);
                    },
                    child: SvgPicture.asset(
                      "${AppValues.imagePath}notification.svg",
                      height: 49.78.r,
                      width: 49.78.r,
                      fit: BoxFit.cover,
                    ),
                  )
                : SizedBox(
                    height: 49.78.r,
                    width: 49.78.r,
                  ),
          ],
        ),
      ],
    );
  }
}
