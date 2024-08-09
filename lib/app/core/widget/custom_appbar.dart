import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomAppBar extends StatefulWidget {
  final String title;
  final bool? isBaseScreen;

  const CustomAppBar({super.key, required this.title, this.isBaseScreen = false});

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();
}

class _CustomAppBarState extends State<CustomAppBar> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 20.r,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            widget.isBaseScreen == false
                ? SvgPicture.asset(
                    "assets/images/back.svg",
                    height: 49.78.r,
                    width: 49.78.r,
                    fit: BoxFit.cover,
                  )
                : SizedBox(
                    height: 49.78.r,
                    width: 49.78.r,
                  ),
            Text(
              widget.title,
              style: nexaTRegular.copyWith(
                fontSize: 20.sp,
                color: AppColors.newColor1,
              ),
            ),
            SvgPicture.asset(
              "assets/images/notification.svg",
              height: 49.78.r,
              width: 49.78.r,
              fit: BoxFit.cover,
            ),
          ],
        ),
      ],
    );
  }
}
