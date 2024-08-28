import 'dart:async';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/data/local/secure_storage/secure_storage.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  // ignore: use_super_parameters
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    time();
  }

  time() async {
    Timer(
      const Duration(seconds: 3),
      () async {
        // await SecureStorage.deleteAll();

        String isLoggedIn = await SecureStorage.readSecureData(AppValues.IS_LOGGED_IN);
        if (isLoggedIn == '1') {
          Get.offNamed(RouterName.main);
        } else {
          Get.offNamed(RouterName.intro);
          // Get.offNamed(RouterName.main);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.newColor0,
        body: SizedBox(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Scrollbar(
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    "SHAReDOCS",
                    style: nexaTBold.copyWith(
                      fontSize: 44.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.newColor2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
