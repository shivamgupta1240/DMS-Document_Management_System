import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/core/widget/custom_search_widget.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class FileListWidget extends StatefulWidget {
  final Color primaryColor;
  final Color secondaryColor;
  final Color shareColor;
  final Color shareTextColor;
  final int index;

  const FileListWidget({
    super.key,
    required this.primaryColor,
    required this.secondaryColor,
    required this.index,
    required this.shareColor,
    required this.shareTextColor,
  });

  @override
  State<FileListWidget> createState() => _FileListWidgetState();
}

class _FileListWidgetState extends State<FileListWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.r),
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              color: AppColors.newColor0,
              borderRadius: BorderRadius.circular(8.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.4), //color of shadow
                  spreadRadius: 1,
                  blurRadius: 3,
                  offset: const Offset(0, 2), // changes position of shadow
                ),
              ],
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  widget.index == 1
                      ? "assets/images/pdf.svg"
                      : widget.index == 2
                          ? "assets/images/docs.svg"
                          : "assets/images/excel.svg",
                  // height: 95.r,
                  // width: 92.r,
                  fit: BoxFit.cover,
                ),
                SizedBox(
                  width: 17.r,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 3.r,
                              vertical: 4.r,
                            ),
                            decoration: BoxDecoration(
                              color: widget.secondaryColor,
                              borderRadius: BorderRadius.circular(5.r),
                            ),
                            child: Text(
                              "Gujarat Project",
                              style: nexaTRegular.copyWith(
                                fontSize: 10.sp,
                                color: widget.primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 2.r,
                      ),
                      Text(
                        "Employee Report",
                        style: nexaTXBold.copyWith(
                          fontSize: 12.sp,
                          color: AppColors.newColor1,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(
                        height: 3.r,
                      ),
                      Text(
                        "08-07-2024 | 5.8 MB",
                        style: nexaTRegular.copyWith(
                          fontSize: 9.sp,
                          color: AppColors.newColor1,
                        ),
                      ),
                      SizedBox(
                        height: 3.r,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SvgPicture.asset(
                            "assets/images/clock.svg",
                            height: 7.r,
                            width: 7.r,
                            fit: BoxFit.cover,
                          ),
                          SizedBox(
                            width: 3.r,
                          ),
                          Text(
                            "Updating 15min ago",
                            style: nexaTRegular.copyWith(
                              fontSize: 8.sp,
                              color: AppColors.newColor12,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 5.r,
                      ),
                      Container(
                        width: Get.width,
                        height: 0.7.r,
                        color: AppColors.newColor23,
                      ),
                      SizedBox(
                        height: 3.r,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            'Collaboration : ',
                            style: nexaTRegular.copyWith(
                              color: AppColors.newColor1,
                              fontSize: 11.sp,
                            ),
                          ),
                          Expanded(
                            child: SizedBox(
                              width: Get.width,
                              child: Stack(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: AppColors.newColor0,
                                      borderRadius: BorderRadius.circular(100.r),
                                    ),
                                    padding: EdgeInsets.all(3.r),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(100.r),
                                      child: Image.network(
                                        "https://www.profilebakery.com/wp-content/uploads/2023/04/LINKEDIN-Profile-Picture-AI.jpg",
                                        fit: BoxFit.cover,
                                        height: 29.r,
                                        width: 29.r,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 25.r,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: AppColors.newColor0,
                                        borderRadius: BorderRadius.circular(100.r),
                                      ),
                                      padding: EdgeInsets.all(3.r),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(100.r),
                                        child: Image.network(
                                          "https://www.profilebakery.com/wp-content/uploads/2023/04/LINKEDIN-Profile-Picture-AI.jpg",
                                          fit: BoxFit.cover,
                                          height: 29.r,
                                          width: 29.r,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 50.r,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: AppColors.newColor0,
                                        borderRadius: BorderRadius.circular(100.r),
                                      ),
                                      padding: EdgeInsets.all(3.r),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(100.r),
                                        child: Image.network(
                                          "https://www.profilebakery.com/wp-content/uploads/2023/04/LINKEDIN-Profile-Picture-AI.jpg",
                                          fit: BoxFit.cover,
                                          height: 29.r,
                                          width: 29.r,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 75.r,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: AppColors.newColor0,
                                        borderRadius: BorderRadius.circular(100.r),
                                      ),
                                      padding: EdgeInsets.all(3.r),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(100.r),
                                        child: Image.network(
                                          "https://www.profilebakery.com/wp-content/uploads/2023/04/LINKEDIN-Profile-Picture-AI.jpg",
                                          fit: BoxFit.cover,
                                          height: 29.r,
                                          width: 29.r,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 115.r,
                                    top: 0,
                                    bottom: 0,
                                    child: Container(
                                      // color: Colors.red,
                                      alignment: Alignment.center,
                                      child: Text(
                                        "6+",
                                        style: nexaTBold.copyWith(
                                          color: widget.primaryColor,
                                          fontSize: 12.sp,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: GestureDetector(
              onTap: () {
                _showMenu(context, widget.index);
                // showMoreOptions(context);
              },
              child: Container(
                color: Colors.transparent,
                padding: EdgeInsets.all(20.r),
                child: SvgPicture.asset(
                  "assets/images/hmore.svg",
                  height: 4.r,
                  width: 18.r,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showMenu(BuildContext context, int index) {
    final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
    final RenderBox itemBox = context.findRenderObject() as RenderBox;
    final Offset itemPosition = itemBox.localToGlobal(Offset.zero);

    showMenu(
      context: context,
      position: RelativeRect.fromLTRB(
        overlay.size.width - itemPosition.dx,
        itemPosition.dy + 40.r, // Adjust this value to position above the item
        itemPosition.dx,
        overlay.size.height - itemPosition.dy,
      ),
      menuPadding: EdgeInsets.all(7.r),
      items: [
        PopupMenuItem(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(5.r),
                      child: GestureDetector(
                        onTap: () {
                          Get.back();
                          Get.toNamed(RouterName.upload);
                        },
                        child: SvgPicture.asset(
                          "assets/images/new_edit.svg",
                          height: 34.w,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 5.r,
                  ),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(5.r),
                      child: GestureDetector(
                        onTap: () {
                          Get.back();
                          deleteDialog(context);
                        },
                        child: SvgPicture.asset(
                          "assets/images/new_del.svg",
                          height: 34.w,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 5.r,
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(5.r),
                      child: GestureDetector(
                        onTap: () {
                          Get.back();
                          showShareModalView(context);
                        },
                        child: SvgPicture.asset(
                          "assets/images/new_share.svg",
                          height: 34.w,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 5.r,
                  ),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(5.r),
                      child: GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: SvgPicture.asset(
                          "assets/images/new_move.svg",
                          height: 34.w,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 5.r,
              ),
              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(5.r),
                      child: GestureDetector(
                        onTap: () {
                          Get.back();
                          // Get.toNamed(RouterName.myFavorite);
                        },
                        child: SvgPicture.asset(
                          "assets/images/new_fav.svg",
                          height: 34.w,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
      color: AppColors.newColor0,
    );
  }

  showMoreOptions(context) {
    return showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return Wrap(
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.newColor0,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40.r),
                  topRight: Radius.circular(40.r),
                ),
              ),
              padding: EdgeInsets.symmetric(horizontal: 34.r),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  SizedBox(
                    height: 15.r,
                  ),
                  SvgPicture.asset(
                    "assets/images/line.svg",
                    height: 5.r,
                    width: 78.r,
                    fit: BoxFit.cover,
                  ),
                  SizedBox(
                    height: 24.r,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8.r),
                          child: GestureDetector(
                            onTap: () {
                              Get.back();
                              Get.toNamed(RouterName.upload);
                            },
                            child: SvgPicture.asset(
                              "assets/images/new_edit.svg",
                              height: 56.r,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 24.r,
                      ),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8.r),
                          child: GestureDetector(
                            onTap: () {
                              Get.back();
                              deleteDialog(context);
                            },
                            child: SvgPicture.asset(
                              "assets/images/new_del.svg",
                              height: 56.r,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 24.r,
                      ),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8.r),
                          child: GestureDetector(
                            onTap: () {
                              Get.back();
                              showShareModalView(context);
                            },
                            child: SvgPicture.asset(
                              "assets/images/new_share.svg",
                              height: 56.r,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20.r,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8.r),
                          child: GestureDetector(
                            onTap: () {
                              Get.back();
                              // Get.toNamed(RouterName.upload);
                            },
                            child: SvgPicture.asset(
                              "assets/images/new_move.svg",
                              height: 56.r,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 24.r,
                      ),
                      Expanded(
                        flex: 2,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8.r),
                          child: GestureDetector(
                            onTap: () {
                              Get.back();
                              // Get.toNamed(RouterName.myFavorite);
                            },
                            child: SvgPicture.asset(
                              "assets/images/new_fav.svg",
                              height: 56.r,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 36.r,
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> deleteDialog(context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.newColor0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
          ),
          contentPadding: EdgeInsets.zero,
          content: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              color: AppColors.newColor0,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 20.r,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 27.r),
                  child: Text(
                    "Delete",
                    style: nexaTBold.copyWith(
                      fontSize: 20.sp,
                      color: AppColors.newColor2,
                    ),
                  ),
                ),
                SizedBox(
                  height: 11.r,
                ),
                Container(
                  height: 1.r,
                  color: AppColors.newColor52,
                ),
                SizedBox(
                  height: 15.r,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 27.r),
                  child: Text(
                    "Are you sure you want to delete this item?",
                    style: nexaTRegular.copyWith(
                      fontSize: 12.sp,
                      color: AppColors.newColor45,
                    ),
                  ),
                ),
                SizedBox(
                  height: 20.r,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 27.r),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 25.r, vertical: 7.r),
                          decoration: BoxDecoration(
                            color: AppColors.newColor0,
                            borderRadius: BorderRadius.circular(5.r),
                            border: Border.all(
                              width: 1.r,
                              color: AppColors.newColor1,
                            ),
                          ),
                          child: Text(
                            "Cancel",
                            style: nexaTBold.copyWith(
                              fontSize: 12.sp,
                              color: AppColors.newColor45,
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 25.r, vertical: 7.r),
                          decoration: BoxDecoration(
                            color: AppColors.newColor2,
                            borderRadius: BorderRadius.circular(5.r),
                          ),
                          child: Text(
                            "Delete",
                            style: nexaTBold.copyWith(
                              fontSize: 12.sp,
                              color: AppColors.newColor0,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 36.r,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  bool isTeamSelected = true;
  bool isSelected = false;

  showShareModalView(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return Wrap(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40.r),
                topRight: Radius.circular(40.r),
              ),
              child: StatefulBuilder(
                builder: (context, setState) {
                  return Container(
                    width: Get.width,
                    height: Get.height * 0.5,
                    decoration: BoxDecoration(
                      color: AppColors.newColor0,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(40.r),
                        topRight: Radius.circular(40.r),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Padding(
                            padding: EdgeInsets.all(26.r),
                            child: const CustomSearchWidget(
                              hintText: "Search Project...",
                              hideFilter: true,
                            ),
                          ),
                          Container(
                            color: AppColors.newColor61,
                            child: Row(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      isTeamSelected = true;
                                      setState(() {});
                                    },
                                    child: Container(
                                      color: Colors.transparent,
                                      child: Stack(
                                        alignment: Alignment.bottomCenter,
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.only(top: 24.r, bottom: 20.r),
                                            child: Text(
                                              "Team",
                                              textAlign: TextAlign.center,
                                              style: nexaTRegular.copyWith(
                                                color: isTeamSelected ? AppColors.newColor2 : AppColors.newColor1,
                                                fontSize: 16.sp,
                                              ),
                                            ),
                                          ),
                                          if (isTeamSelected)
                                            Container(
                                              height: 4.r,
                                              color: AppColors.newColor2,
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 10.w,
                                ),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      isTeamSelected = false;
                                      setState(() {});
                                    },
                                    child: Container(
                                      color: Colors.transparent,
                                      child: Stack(
                                        alignment: Alignment.bottomCenter,
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.only(top: 24.r, bottom: 20.r),
                                            child: Text(
                                              "Person",
                                              textAlign: TextAlign.center,
                                              style: nexaTRegular.copyWith(
                                                color: isTeamSelected ? AppColors.newColor1 : AppColors.newColor2,
                                                fontSize: 16.sp,
                                              ),
                                            ),
                                          ),
                                          if (!isTeamSelected)
                                            Container(
                                              height: 4.r,
                                              color: AppColors.newColor2,
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 24.r,
                          ),
                          if (isTeamSelected)
                            ListView.builder(
                              itemCount: 6,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                final shareColor = AppColors.shareColors[index % AppColors.shareColors.length];
                                final shareTextColor = AppColors.shareTextColors[index % AppColors.shareTextColors.length];
                                return GestureDetector(
                                  onTap: () {
                                    isSelected = !isSelected;
                                    setState(() {});
                                  },
                                  child: Container(
                                    color: Colors.transparent,
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            SizedBox(
                                              width: 5.r,
                                            ),
                                            Checkbox(
                                              value: isSelected,
                                              onChanged: (value) {
                                                isSelected = value!;
                                                setState(() {});
                                              },
                                              activeColor: AppColors.newColor2.withOpacity(0.28),
                                              checkColor: AppColors.newColor1,
                                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                              side: BorderSide.none,
                                            ),
                                            SizedBox(
                                              width: 5.r,
                                            ),
                                            Expanded(
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(vertical: 9.r),
                                                child: Row(
                                                  children: [
                                                    ClipRRect(
                                                      borderRadius: BorderRadius.circular(100.r),
                                                      child: Container(
                                                        height: 55.r,
                                                        width: 55.r,
                                                        color: shareColor,
                                                        alignment: Alignment.center,
                                                        child: Text(
                                                          "I",
                                                          style: nexaTBold.copyWith(
                                                            color: shareTextColor,
                                                            fontSize: 24.sp,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: 23.r,
                                                    ),
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        mainAxisAlignment: MainAxisAlignment.center,
                                                        children: [
                                                          Text(
                                                            "Infinity Team",
                                                            style: nexaTXBold.copyWith(
                                                              color: AppColors.newColor1,
                                                              fontSize: 18.sp,
                                                            ),
                                                          ),
                                                          Text(
                                                            "122 Member",
                                                            style: nexaTRegular.copyWith(
                                                              color: AppColors.newColor72,
                                                              fontSize: 10.sp,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SvgPicture.asset(
                                          "assets/images/newline.svg",
                                          height: 2.r,
                                          width: Get.width,
                                          fit: BoxFit.cover,
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            )
                          else
                            ListView.builder(
                              itemCount: 6,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                final shareColor = AppColors.shareColors[index % AppColors.shareColors.length];
                                final shareTextColor = AppColors.shareTextColors[index % AppColors.shareTextColors.length];
                                return GestureDetector(
                                  onTap: () {
                                    isSelected = !isSelected;
                                    setState(() {});
                                  },
                                  child: Container(
                                    color: Colors.transparent,
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            SizedBox(
                                              width: 5.r,
                                            ),
                                            Checkbox(
                                              value: isSelected,
                                              onChanged: (value) {
                                                isSelected = value!;
                                                setState(() {});
                                              },
                                              activeColor: AppColors.newColor2.withOpacity(0.28),
                                              checkColor: AppColors.newColor1,
                                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                              side: BorderSide.none,
                                            ),
                                            SizedBox(
                                              width: 5.r,
                                            ),
                                            Expanded(
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(vertical: 9.r),
                                                child: Row(
                                                  children: [
                                                    ClipRRect(
                                                      borderRadius: BorderRadius.circular(100.r),
                                                      child: Image.network(
                                                        "https://www.profilebakery.com/wp-content/uploads/2023/04/LINKEDIN-Profile-Picture-AI.jpg",
                                                        fit: BoxFit.cover,
                                                        height: 55.r,
                                                        width: 55.r,
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: 23.r,
                                                    ),
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        mainAxisAlignment: MainAxisAlignment.center,
                                                        children: [
                                                          Text(
                                                            "Manish Joshi",
                                                            style: nexaTXBold.copyWith(
                                                              color: AppColors.newColor1,
                                                              fontSize: 18.sp,
                                                            ),
                                                          ),
                                                          Text(
                                                            "@manish122@gmail.com",
                                                            style: nexaTRegular.copyWith(
                                                              color: AppColors.newColor72,
                                                              fontSize: 10.sp,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SvgPicture.asset(
                                          "assets/images/newline.svg",
                                          height: 2.r,
                                          width: Get.width,
                                          fit: BoxFit.cover,
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          SizedBox(
                            height: 36.r,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
