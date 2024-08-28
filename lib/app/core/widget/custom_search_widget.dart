import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomSearchWidget extends StatefulWidget {
  final TextEditingController? controller;
  final void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;
  final void Function()? onEditingComplete;
  final bool? hideFilter;
  final String? hintText;

  const CustomSearchWidget({
    super.key,
    this.controller,
    this.onChanged,
    this.onFieldSubmitted,
    this.onEditingComplete,
    this.hideFilter = false,
    this.hintText,
  });

  @override
  State<CustomSearchWidget> createState() => _CustomSearchWidgetState();
}

class _CustomSearchWidgetState extends State<CustomSearchWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 15.r),
            height: 57.r,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(11.r),
              border: Border.all(
                width: 1.5.r,
                color: AppColors.newColor14,
              ),
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  "${AppValues.imagePath}sear.svg",
                  height: 22.8.r,
                  width: 22.8.r,
                  fit: BoxFit.cover,
                ),
                SizedBox(
                  width: 20.r,
                ),
                Expanded(
                  child: TextFormField(
                    controller: widget.controller,
                    onChanged: widget.onChanged,
                    onFieldSubmitted: widget.onFieldSubmitted,
                    onEditingComplete: widget.onEditingComplete,
                    style: nexaTRegular.copyWith(
                      fontSize: 14.sp,
                      color: AppColors.newColor15,
                    ),
                    decoration: InputDecoration.collapsed(
                      hintText: widget.hintText ?? "Search File.......",
                      hintStyle: nexaTRegular.copyWith(
                        fontSize: 14.sp,
                        color: AppColors.newColor15,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (widget.hideFilter == false) ...[
          SizedBox(
            width: 5.r,
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 15.r),
            height: 57.r,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(11.r),
              border: Border.all(
                width: 1.5.r,
                color: AppColors.newColor14,
              ),
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              "${AppValues.imagePath}filter.svg",
              height: 22.r,
              width: 26.r,
              fit: BoxFit.cover,
            ),
          ),
        ]
      ],
    );
  }
}
