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
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: widget.maxLines,
      minLines: widget.minLines,
      obscureText: widget.obscureText ?? false,
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      cursorColor: Colors.black,
      scrollPadding: EdgeInsets.zero,
      decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 25.r, vertical: 18.r),
          label: widget.labelWidget,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          floatingLabelStyle: const TextStyle(
            color: Colors.grey,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(width: 1, color: Colors.grey),
            borderRadius: BorderRadius.circular(5),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(width: 1, color: Colors.grey),
            borderRadius: BorderRadius.circular(5),
          ),
          prefixIcon: widget.prefixIcon,
          prefixIconConstraints: const BoxConstraints(),
          suffixIcon: widget.suffixIcon,
          suffixIconConstraints: const BoxConstraints()),
    );
  }
}
