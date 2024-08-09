import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSubmitButton extends StatefulWidget {
  final String title;
  final void Function() onTap;

  const CustomSubmitButton({super.key, required this.title, required this.onTap});

  @override
  State<CustomSubmitButton> createState() => _CustomSubmitButtonState();
}

class _CustomSubmitButtonState extends State<CustomSubmitButton> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 15.r),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.r),
          color: AppColors.newColor2,
        ),
        alignment: Alignment.center,
        child: Text(
          widget.title,
          style: nexaTBold.copyWith(
            color: AppColors.newColor0,
            fontSize: 22.r,
          ),
        ),
      ),
    );
  }
}
