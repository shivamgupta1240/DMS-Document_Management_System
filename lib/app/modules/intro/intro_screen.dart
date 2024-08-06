import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/modules/intro/intro_binding.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class IntroScreen extends BaseView<IntroController> {
  @override
  Widget vBuilder(BuildContext context, controller) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          SafeArea(
            child: Container(
              height: Get.height,
              color: Colors.white,
              child: Column(
                children: [
                  Expanded(
                    flex: 4,
                    child: Image.network(
                      "https://www.careerpathexpo.ie/wp-content/uploads/2020/10/civil-engineering-1-scaled-1.jpg",
                      fit: BoxFit.cover,
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 30.r),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            "SHARe Docs",
                            style: TextStyle(
                              fontSize: 44.r,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Container(
                            height: 2.r,
                            width: Get.width * 0.2,
                            color: Colors.black,
                          ),
                          Text(
                            "BUILDING A\nSUSTAINABLE FUTURE",
                            style: TextStyle(
                              fontSize: 30.r,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5.r),
                              border: Border.all(
                                color: Colors.black,
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      FocusManager.instance.primaryFocus
                                          ?.unfocus();
                                      Get.offNamed(RouterName.login);
                                    },
                                    child: Container(
                                      padding:
                                          EdgeInsets.symmetric(vertical: 12.r),
                                      decoration: BoxDecoration(
                                        color: Colors.black,
                                        borderRadius:
                                            BorderRadius.circular(5.r),
                                        border: Border.all(
                                          color: Colors.black,
                                        ),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        "Login",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 14.r,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      FocusManager.instance.primaryFocus
                                          ?.unfocus();
                                      Get.offNamed(RouterName.register);
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      child: Text(
                                        "Register",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 14.r,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Obx(() => controller.isLoading.value
              ? const LoaderWidget()
              : const SizedBox.shrink())
        ],
      ),
    );
  }
}
