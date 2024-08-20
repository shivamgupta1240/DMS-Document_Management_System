import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController controller;
  final TextInputType keyboardType;
  final Widget labelWidget;
  final Widget prefixIcon;
  final Widget? suffixIcon;
  final bool? obscureText;
  final int? maxLines;
  final int? minLines;
  final FocusNode? focusNode;
  final void Function(String)? onChanged;
  final TextCapitalization? textCapitalization;
  final TextInputAction? textInputAction;
  final void Function()? onEditingComplete;
  final void Function(String)? onFieldSubmitted;
  final void Function()? onTap;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.keyboardType,
    required this.labelWidget,
    required this.prefixIcon,
    this.suffixIcon,
    this.obscureText,
    this.maxLines,
    this.minLines,
    this.focusNode,
    this.onChanged,
    this.textCapitalization,
    this.textInputAction,
    this.onEditingComplete,
    this.onFieldSubmitted,
    this.onTap,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: widget.onTap,
      onEditingComplete: widget.onEditingComplete,
      onFieldSubmitted: widget.onFieldSubmitted,
      textCapitalization: widget.textCapitalization ?? TextCapitalization.none,
      textInputAction: widget.textInputAction ?? TextInputAction.next,
      onChanged: widget.onChanged,
      maxLines: widget.maxLines,
      minLines: widget.minLines,
      obscureText: widget.obscureText ?? false,
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      cursorColor: Colors.black,
      scrollPadding: EdgeInsets.zero,
      focusNode: widget.focusNode,
      style: nexaTRegular.copyWith(
        fontSize: 14.sp,
        color: AppColors.newColor1,
      ),
      decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 25.r, vertical: 18.r),
          label: widget.labelWidget,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(width: 1.r, color: AppColors.newColor47),
            borderRadius: BorderRadius.circular(5),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(width: 1.r, color: AppColors.newColor59),
            borderRadius: BorderRadius.circular(5),
          ),
          prefixIcon: widget.prefixIcon,
          prefixIconConstraints: const BoxConstraints(),
          suffixIcon: widget.suffixIcon,
          suffixIconConstraints: const BoxConstraints()),
    );
  }
}
