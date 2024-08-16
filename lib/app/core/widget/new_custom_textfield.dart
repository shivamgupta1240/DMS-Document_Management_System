import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NewCustomTextField extends StatefulWidget {
  final TextEditingController controller;
  final TextInputType keyboardType;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool? obscureText;
  final int? maxLines;
  final int? minLines;
  final String hintText;
  final TextCapitalization? textCapitalization;
  final TextInputAction? textInputAction;

  const NewCustomTextField({
    super.key,
    required this.controller,
    required this.keyboardType,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText,
    this.maxLines,
    this.minLines,
    required this.hintText,
    this.textCapitalization,
    this.textInputAction,
  });

  @override
  State<NewCustomTextField> createState() => _NewCustomTextFieldState();
}

class _NewCustomTextFieldState extends State<NewCustomTextField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 21.r, horizontal: 20.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(
          width: 1.r,
          color: AppColors.newColor34,
        ),
      ),
      child: Row(
        children: [
          if (widget.prefixIcon != null) ...[
            widget.prefixIcon ?? const SizedBox.shrink(),
            SizedBox(
              width: 24.r,
            ),
          ],
          Expanded(
            child: TextFormField(
              textCapitalization: widget.textCapitalization ?? TextCapitalization.none,
              textInputAction: widget.textInputAction ?? TextInputAction.next,
              maxLines: widget.maxLines ?? 1,
              minLines: widget.minLines ?? 1,
              obscureText: widget.obscureText ?? false,
              controller: widget.controller,
              keyboardType: widget.keyboardType,
              style: nexaTRegular.copyWith(
                fontSize: 16.sp,
                color: AppColors.newColor33,
              ),
              decoration: InputDecoration.collapsed(
                hintText: widget.hintText,
                hintStyle: nexaTRegular.copyWith(
                  fontSize: 16.sp,
                  color: AppColors.newColor32,
                ),
              ),
            ),
          ),
          if (widget.suffixIcon != null) ...[
            SizedBox(
              width: 20.r,
            ),
            widget.suffixIcon ?? const SizedBox.shrink(),
          ],
        ],
      ),
    );
  }
}
