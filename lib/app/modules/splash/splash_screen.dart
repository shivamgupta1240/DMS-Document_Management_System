import 'dart:async';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/data/local/secure_storage/secure_storage.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // time();
  }

  time() async {
    Timer(
      const Duration(seconds: 3),
      () async {
        // await SecureStorage.deleteAll();

        String isLoggedIn =
            await SecureStorage.readSecureData(AppValues.IS_LOGGED_IN);
        if (isLoggedIn == '1') {
          Get.offNamed(RouterName.home);
        } else {
          Get.offNamed(RouterName.login);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SizedBox(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Stack(
            children: [
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Text(
                    "SHARE DOCS",
                    style: TextStyle(
                      fontSize: 28.r,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
