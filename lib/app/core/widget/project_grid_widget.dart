import 'package:document_management_system/app/core/values/app_colors.dart';
import 'package:document_management_system/app/core/values/text_styles.dart';
import 'package:document_management_system/app/core/widget/custom_search_widget.dart';
import 'package:document_management_system/app/routes/router_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class ProjectGridWidget extends StatefulWidget {
  final Color primaryColor;
  final Color secondaryColor;
  final Color ternaryColor;
  final int index;

  const ProjectGridWidget({
    super.key,
    required this.primaryColor,
    required this.secondaryColor,
    required this.ternaryColor,
    required this.index,
  });

  @override
  State<ProjectGridWidget> createState() => _ProjectGridWidgetState();
}

class _ProjectGridWidgetState extends State<ProjectGridWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(RouterName.projectDetail);
      },
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.all(19.r),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.r),
              color: widget.secondaryColor,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "Gujarat\nProject",
                  style: nexaTBold.copyWith(
                    fontSize: 18.sp,
                    color: AppColors.newColor24,
                  ),
                  maxLines: 2,
                ),
                SizedBox(
                  height: 13.r,
                ),
                Text(
                  "45 DOCS",
                  style: nexaTBold.copyWith(
                    fontSize: 15.sp,
                    color: widget.primaryColor,
                  ),
                ),
                SizedBox(
                  height: 13.r,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Collaboration : ',
                            style: nexaTRegular.copyWith(
                              color: AppColors.newColor1,
                              fontSize: 12.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 7.r,
                    ),
                    SizedBox(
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
                  ],
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: EdgeInsets.only(bottom: 7.r),
              child: GestureDetector(
                onTapDown: (TapDownDetails details) {
                  _showMenu(context, widget.index, details.globalPosition);
                },
                // onTap: () {
                //   _showMenu(context, widget.index);
                //   // showMoreOptions(context);
                // },
                child: Container(
                  color: Colors.transparent,
                  padding: EdgeInsets.all(20.r),
                  child: SvgPicture.asset(
                    "assets/images/more.svg",
                    height: 18.r,
                    width: 4.r,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: -45,
            right: -10,
            child: Text(
              widget.index == 1
                  ? "C"
                  : widget.index == 2
                      ? "J"
                      : widget.index == 3
                          ? "D"
                          : widget.index == 4
                              ? "H"
                              : widget.index == 5
                                  ? "K"
                                  : "G",
              style: nexaTXBold.copyWith(
                fontSize: 130.sp,
                color: widget.ternaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showMenu(BuildContext context, int index, Offset offset) {
    final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
    final RenderBox itemBox = context.findRenderObject() as RenderBox;
    final Offset itemPosition = itemBox.localToGlobal(Offset.zero);
    showMenu(
      context: context,
      position: RelativeRect.fromLTRB(
        overlay.size.width - itemPosition.dx,
        itemPosition.dy + 80.r,
        overlay.size.width - offset.dx,
        overlay.size.height - offset.dy,
        // offset.dx,
        // offset.dy,
        // overlay.size.width - offset.dx,
        // overlay.size.height - offset.dy,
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
                  const Spacer(),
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
