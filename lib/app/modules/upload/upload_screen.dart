// ignore_for_file: avoid_print

import 'package:document_management_system/app/core/base/base_view.dart';
import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/app_values.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/core/widget/custom_appbar.dart';
import 'package:document_management_system/app/core/widget/custom_textfield.dart';
import 'package:document_management_system/app/core/widget/loader.dart';
import 'package:document_management_system/app/modules/upload/upload_binding.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

// ignore: use_key_in_widget_constructors
class UploadScreen extends BaseView<UploadController> {
  @override
  Widget vBuilder(BuildContext context, controller) {
    bool keyboardIsOpened = MediaQuery.of(context).viewInsets.bottom != 0.0;
    return Scaffold(
      backgroundColor: AppColors.newColor0,
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 34.r),
              child: Column(
                children: [
                  CustomAppBar(title: "Upload ${controller.fileTypeName}"),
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
                          InkWell(
                            onTap: () {
                              debugPrint(controller.fileNameFocusNode.hasFocus.toString());
                              debugPrint(controller.projectNameFocusNode.hasFocus.toString());
                              debugPrint(controller.searchTagsFocusNode.hasFocus.toString());
                              debugPrint("<<<<<<<<<<<<<<<<<");
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 14.r, vertical: 17.r),
                              decoration: BoxDecoration(
                                color: AppColors.newColor53,
                                borderRadius: BorderRadius.circular(11.r),
                              ),
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    "${AppValues.imagePath}cloud.svg",
                                    width: 45.r,
                                    height: 45.r,
                                    fit: BoxFit.cover,
                                  ),
                                  SizedBox(
                                    width: 13.r,
                                  ),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Upload files",
                                        style: nexaTXBold.copyWith(
                                          fontSize: 16.sp,
                                          color: AppColors.newColor56,
                                        ),
                                      ),
                                      Text(
                                        "Select and upload the files of your choice",
                                        style: nexaTXBold.copyWith(
                                          fontSize: 12.sp,
                                          color: AppColors.newColor57,
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 27.r,
                          ),
                          GestureDetector(
                            onTap: () async {
                              controller.selectFileFromDevice();
                            },
                            child: DottedBorder(
                              color: AppColors.newColor58,
                              radius: Radius.circular(15.r),
                              borderType: BorderType.RRect,
                              dashPattern: const [5, 5],
                              strokeWidth: 1.5.r,
                              child: Container(
                                width: Get.width,
                                padding: EdgeInsets.symmetric(vertical: 60.r),
                                decoration: BoxDecoration(
                                  color: AppColors.newColor0,
                                  borderRadius: BorderRadius.circular(15.r),
                                ),
                                child: Column(
                                  children: [
                                    SvgPicture.asset(
                                      "${AppValues.imagePath}cloud.svg",
                                      width: 45.r,
                                      height: 45.r,
                                      fit: BoxFit.cover,
                                    ),
                                    SizedBox(
                                      height: 10.r,
                                    ),
                                    Text(
                                      "Choose a file or drag & drop it here",
                                      style: nexaTXBold.copyWith(
                                        fontSize: 14.sp,
                                        color: AppColors.newColor56,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 25.r,
                          ),
                          CustomTextField(
                            onTap: () {
                              controller.update();
                            },
                            onEditingComplete: () {
                              controller.projectNameFocusNode.requestFocus();
                              controller.update();
                            },
                            textInputAction: TextInputAction.none,
                            focusNode: controller.fileNameFocusNode,
                            controller: controller.fileNameController,
                            keyboardType: TextInputType.text,
                            labelWidget: Text(
                              "File Name",
                              style: nexaTRegular.copyWith(
                                fontSize: 14.sp,
                                color: controller.fileNameFocusNode.hasFocus ? AppColors.newColor59 : AppColors.newColor1,
                              ),
                            ),
                            suffixIcon: controller.fileNameController.text.trim().isNotEmpty
                                ? GestureDetector(
                                    onTap: () {
                                      controller.fileNameController.clear();
                                      controller.update();
                                    },
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 13.r),
                                      child: SvgPicture.asset(
                                        "${AppValues.imagePath}cross.svg",
                                        width: 18.w,
                                        height: 18.w,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  )
                                : Padding(
                                    padding: EdgeInsets.only(right: 15.r),
                                    child: const SizedBox.shrink(),
                                  ),
                            maxLines: 1,
                            minLines: 1,
                            obscureText: false,
                            prefixIcon: Padding(
                              padding: EdgeInsets.only(left: 15.r),
                              child: const SizedBox.shrink(),
                            ),
                          ),
                          SizedBox(
                            height: 25.r,
                          ),
                          CustomTextField(
                            onTap: () {
                              controller.update();
                            },
                            onEditingComplete: () {
                              controller.searchTagsFocusNode.requestFocus();
                              controller.update();
                            },
                            textInputAction: TextInputAction.none,
                            focusNode: controller.projectNameFocusNode,
                            controller: controller.projectNameController,
                            keyboardType: TextInputType.text,
                            labelWidget: Text(
                              "Project Name",
                              style: nexaTRegular.copyWith(
                                fontSize: 14.sp,
                                color: controller.projectNameFocusNode.hasFocus ? AppColors.newColor59 : AppColors.newColor1,
                              ),
                            ),
                            suffixIcon: controller.projectNameController.text.trim().isNotEmpty
                                ? GestureDetector(
                                    onTap: () {
                                      controller.projectNameController.clear();
                                      controller.update();
                                    },
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 13.r),
                                      child: SvgPicture.asset(
                                        "${AppValues.imagePath}cross.svg",
                                        width: 18.w,
                                        height: 18.w,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  )
                                : Padding(
                                    padding: EdgeInsets.only(right: 15.r),
                                    child: const SizedBox.shrink(),
                                  ),
                            maxLines: 1,
                            minLines: 1,
                            obscureText: false,
                            prefixIcon: Padding(
                              padding: EdgeInsets.only(left: 15.r),
                              child: const SizedBox.shrink(),
                            ),
                          ),
                          SizedBox(
                            height: 25.r,
                          ),
                          CustomTextField(
                            onTap: () {
                              controller.update();
                            },
                            onEditingComplete: () {
                              controller.searchTagsFocusNode.unfocus();
                              controller.update();
                            },
                            focusNode: controller.searchTagsFocusNode,
                            onChanged: (value) {
                              controller.suggestions = controller.allTags.where((tag) => tag.toLowerCase().contains(value.toLowerCase())).toList();
                              controller.update();
                            },
                            textInputAction: TextInputAction.done,
                            controller: controller.searchTagsController,
                            keyboardType: TextInputType.text,
                            labelWidget: Text(
                              "Type a tag or keywords",
                              style: nexaTRegular.copyWith(
                                fontSize: 14.sp,
                                color: controller.searchTagsFocusNode.hasFocus ? AppColors.newColor59 : AppColors.newColor1,
                              ),
                            ),
                            suffixIcon: controller.searchTagsController.text.trim().isNotEmpty
                                ? GestureDetector(
                                    onTap: () {
                                      controller.searchTagsController.clear();
                                      controller.suggestions.clear();
                                      FocusManager.instance.primaryFocus?.unfocus();
                                      controller.update();
                                    },
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 13.r),
                                      child: SvgPicture.asset(
                                        "${AppValues.imagePath}cross.svg",
                                        width: 18.w,
                                        height: 18.w,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  )
                                : Padding(
                                    padding: EdgeInsets.only(right: 15.r),
                                    child: const SizedBox.shrink(),
                                  ),
                            maxLines: 1,
                            minLines: 1,
                            obscureText: false,
                            prefixIcon: Padding(
                              padding: EdgeInsets.only(left: 15.r),
                              child: const SizedBox.shrink(),
                            ),
                          ),
                          if (controller.suggestions.isNotEmpty) ...[
                            SizedBox(
                              height: 10.r,
                            ),
                            Container(
                              height: Get.height * 0.25,
                              decoration: BoxDecoration(
                                color: AppColors.newColor43,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(10.r),
                                ),
                              ),
                              child: ListView.builder(
                                itemCount: controller.suggestions.length,
                                itemBuilder: (context, index) {
                                  return ListTile(
                                    title: Text(
                                      controller.suggestions[index],
                                      style: nexaTXBold.copyWith(
                                        fontSize: 14.sp,
                                        color: AppColors.newColor56,
                                      ),
                                    ),
                                    onTap: () {
                                      if (!controller.selectedTags.contains(controller.suggestions[index])) {
                                        controller.selectedTags.add(controller.suggestions[index]);
                                      }
                                      controller.searchTagsController.clear();
                                      controller.suggestions.clear();
                                      FocusManager.instance.primaryFocus?.unfocus();
                                      controller.update();
                                    },
                                  );
                                },
                              ),
                            ),
                          ],
                          SizedBox(
                            height: 10.r,
                          ),
                          tagsViewer(),
                          SizedBox(
                            height: 150.r,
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
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: keyboardIsOpened
          ? const SizedBox.shrink()
          : Wrap(
              children: [
                Container(
                  width: Get.width,
                  color: AppColors.newColor43,
                  padding: EdgeInsets.symmetric(horizontal: 34.r, vertical: 15.r),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Get.back();
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 12.r),
                            decoration: BoxDecoration(
                              color: AppColors.newColor0,
                              borderRadius: BorderRadius.circular(15.r),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              "Cancel",
                              style: nexaTXBold.copyWith(
                                fontSize: 18.sp,
                                color: AppColors.newColor1,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 38.r,
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            controller.checkValidation();
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 12.r),
                            decoration: BoxDecoration(
                              color: AppColors.newColor2,
                              borderRadius: BorderRadius.circular(15.r),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              "Upload",
                              style: nexaTXBold.copyWith(
                                fontSize: 18.sp,
                                color: AppColors.newColor0,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  tagsViewer() {
    return Wrap(
      spacing: 12.r,
      children: controller.selectedTags.asMap().entries.map((entry) {
        int index = entry.key;
        var tag = entry.value;
        final tagColor = AppColors.tagColors[index % AppColors.tagColors.length];
        return FilterChip(
          label: Padding(
            padding: EdgeInsets.only(left: 15.r, right: 9.r),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  tag,
                  style: nexaTBold.copyWith(
                    fontSize: 12.sp,
                    color: AppColors.newColor1,
                  ),
                ),
                SizedBox(
                  width: 15.r,
                ),
                SvgPicture.asset(
                  "${AppValues.imagePath}cross.svg",
                  width: 12.w,
                  height: 12.w,
                  fit: BoxFit.cover,
                ),
              ],
            ),
          ),
          selected: controller.selectedTags.contains(tag),
          onSelected: (bool selected) {
            controller.selectedTags.remove(tag);
            controller.update();
          },
          padding: EdgeInsets.zero,
          labelPadding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(7.r),
            side: BorderSide.none,
          ),
          side: BorderSide.none,
          color: WidgetStateProperty.all(tagColor),
          avatar: const SizedBox.shrink(),
          avatarBoxConstraints: const BoxConstraints(),
        );
      }).toList(),
    );
  }
}
