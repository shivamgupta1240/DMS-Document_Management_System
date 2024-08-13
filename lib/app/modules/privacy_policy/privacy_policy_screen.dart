import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/core/widget/custom_appbar.dart';
import 'package:document_management_system/app/core/widget/custom_search_widget.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/modules/privacy_policy/privacy_policy_binding.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PrivacyPolicyScreen extends BaseView<PrivacyPolicyController> {
  @override
  Widget vBuilder(BuildContext context, controller) {
    return Scaffold(
      backgroundColor: AppColors.newColor0,
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 34.r),
              child: Column(
                children: [
                  const CustomAppBar(title: "Privacy Policy", isBaseScreen: false),
                  SizedBox(
                    height: 15.r,
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 25.r,
                          ),
                          const CustomSearchWidget(
                            hideFilter: true,
                            hintText: "Search...",
                          ),
                          SizedBox(
                            height: 13.r,
                          ),
                          textWidget(
                              heading: 'Disclaimer',
                              description:
                                  "Lorem ipsum dolor sit amet consectetur. Hendrerit nulla ornare pharetra elit erat pharetra in fringilla ut. Penatibus urna mauris viverra sed."),
                          textWidget(
                              heading: 'Introduction',
                              description:
                                  "Lorem ipsum dolor sit amet consectetur. Hendrerit nulla ornare pharetra elit erat pharetra in fringilla ut. Penatibus urna mauris viverra sed rutrum tristique fames ac condimentum. Interdum malesuada consequat amet quam blandit cursus maecenas adipiscing. Leo interdum ullamcorper lorem sed vitae auctor ut lectus. Ut massa eu amet faucibus ultricies venenatis ut nulla. Sollicitudin vivamus convallis potenti ipsum rhoncus diam. Est posuere commodo arcu aliquam nunc convallis. Nunc maecenas auctor vitae tellus."),
                          textWidget(
                            heading: 'Collection',
                          ),
                          textWidget(
                            heading: 'Use',
                          ),
                          textWidget(
                            heading: 'Cookies',
                          ),
                          textWidget(
                            heading: 'Your Rights',
                          ),
                          textWidget(
                            heading: 'Changes to this Privacy Policy',
                          ),
                          textWidget(
                            heading: 'Grievance Officer',
                          ),
                          textWidget(
                            heading: 'Queries',
                          ),
                          SizedBox(
                            height: 70.r,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Obx(() => controller.isLoading.value ? const LoaderWidget() : const SizedBox.shrink())
        ],
      ),
    );
  }

  textWidget({String? heading, String? description}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.r),
      child: Container(
        padding: EdgeInsets.all(16.r),
        width: Get.width,
        decoration: BoxDecoration(
          color: AppColors.newColor53,
          borderRadius: BorderRadius.circular(15.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              heading!,
              style: nexaTXBold.copyWith(
                fontSize: 15.sp,
                color: AppColors.newColor1,
              ),
            ),
            if (description != null) ...[
              SizedBox(
                height: 10.h,
              ),
              Text(
                description!,
                style: nexaTRegular.copyWith(
                  fontSize: 11.sp,
                  color: AppColors.newColor45,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
