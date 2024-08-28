import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoaderWidget extends StatelessWidget {
  // ignore: use_super_parameters
  const LoaderWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.2),
      child: Center(
        child: Container(
          padding: EdgeInsets.all(10.r),
          height: double.infinity,
          width: double.infinity,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: AppColors.newColor0,
          ),
          child: const Center(
            child: CircularProgressIndicator(
              color: AppColors.newColor2,
            ),
          ),
        ),
      ),
    );
  }
}
