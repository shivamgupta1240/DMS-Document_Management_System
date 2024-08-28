// ignore_for_file: use_full_hex_values_for_flutter_colors

import 'package:document_management_system/app/core/utils/material_color_generator.dart';
import 'package:flutter/material.dart';

abstract class AppColors {
  static const Color pageBackground = Color(0xFFFAFBFD);
  static const Color statusBarColor = Color(0xFF38686A);
  static const Color appBarColor = Color(0xFF38686A);
  static const Color appBarIconColor = Color(0xFFFFFFFF);
  static const Color appBarTextColor = Color(0xFFFFFFFF);

  static const Color centerTextColor = Colors.grey;
  static MaterialColor colorPrimarySwatch = MaterialColorGenerator.from(AppColors.orange);
  static const Color colorPrimary = Color(0xFF38686A);
  static const Color colorAccent = Color(0xFF38686A);
  static const Color colorLightGreen = Color(0xFF00EFA7);
  static const Color colorWhite = Color(0xFFFFFFFF);
  static const Color lightGreyColor = Color(0xFFC4C4C4);
  static const Color errorColor = Color(0xFFAB0B0B);
  static const Color colorDark = Color(0xFF323232);

  // Dark theme colors
  static const Color canvasColor = Color(0xffFFFFFF);
  static const Color canvasColorDark = Color(0xFF212121);

  static const Color buttonBgColor = colorPrimary;
  static const Color disabledButtonBgColor = Color(0xFFBFBFC0);
  static const Color defaultRippleColor = Color(0x0338686A);

  static const Color textColorPrimary = Color(0xFF323232);
  static const Color textColorSecondary = Color(0xFF9FA4B0);
  static const Color textColorTag = colorPrimary;
  static const Color textColorGreyLight = Color(0xFFABABAB);
  static const Color textColorGreyDark = Color(0xFF979797);
  static const Color textColorBlueGreyDark = Color(0xFF939699);
  static const Color textColorCyan = Color(0xFF38686A);
  static const Color textColorWhite = Color(0xFFFFFFFF);
  static Color searchFieldTextColor = const Color(0xFF323232).withOpacity(0.5);

  static const Color iconColorDefault = Colors.grey;

  static Color barrierColor = const Color(0xFF000000).withOpacity(0.5);

  static Color timelineDividerColor = const Color(0x5438686A);

  static const Color gradientStartColor = Colors.black87;
  static const Color gradientEndColor = Colors.transparent;
  static const Color silverAppBarOverlayColor = Color(0x80323232);

  static const Color switchActiveColor = colorPrimary;
  static const Color switchInactiveColor = Color(0xFFABABAB);
  static Color elevatedContainerColorOpacity = Colors.grey.withOpacity(0.5);
  static const Color suffixImageColor = Colors.grey;

  static const Color darkBlue = Color(0xff1F1F39);
  static const Color orange = Color(0xffFF7246);
  static const Color pink = Color(0xffFF4689);
  static const Color greenLight = Color(0xff14BC8A);
  static const Color rootBeer = Color(0x26000000);
  static const Color richBlue = Color(0xff0C8BCA);
  static const Color darkSilver = Color(0xff707070);
  static const Color oldSilver = Color(0xff838383);
  static const Color quickSilverWhite = Color(0xff9F9F9F);
  static const Color quickSilver = Color(0xffA6A6A6);
  static const Color silverChalice = Color(0xffadadad);
  static const Color black = Color(0xff000000);
  static const Color purple = Color(0xff3662FF);
  static const Color blue = Color(0xff36BDFF);
  static const Color blue2 = Color(0xff3562ff);
  static const Color red = Color(0xffC51C1C);
  static const Color containerBg = Color(0xffD6D6D6);
  static const Color textRegular = Color(0xffA9A9B0);
  static const Color dark = Color(0xff313131);
  static const Color textSemibold = Color(0xff0296DD);
  static const Color spanishGray = Color(0xff999999);
  static const Color cultured = Color(0xffF5F5F5);
  static const Color philippineGray = Color(0xff8E8E8E);
  static const Color darkGray = Color(0xff7B7B7B);
  static const Color venetianRed = Color(0xffD80D0D);
  static const Color borderColor = Color(0xffDDDDDD);
  static const Color white = Color(0xffFFFFFF);
  static const Color hintColor = Color(0xff868686);
  static const Color grey = Color(0xffADB5BD);
  static const Color lightGrey = Color(0xffE9E9E9);
  static const Color darkBlack = Color(0xff3A3A3A);
  static const Color newBlack = Color(0xff5B5B5B);

  static const Color newColor0 = Color(0xffFFFFFF);
  static const Color newColor1 = Color(0xff000000);
  static const Color newColor2 = Color(0xff0066DD);
  static const Color newColor3 = Color(0xffF5A238);
  static const Color newColor4 = Color(0xff7281FF);
  static const Color newColor5 = Color(0xff81DD91);
  static const Color newColor6 = Color(0xff8CC230);
  static const Color newColor7 = Color(0xffE984FF);
  static const Color newColor8 = Color(0xffB5AF3F);
  static const Color newColor9 = Color(0xff0B8A09);
  static const Color newColor10 = Color(0xffE94F5F);
  static const Color newColor11 = Color(0xff2D7AD4);
  static const Color newColor12 = Color(0xff8D8B8B);
  static const Color newColor13 = Color(0xff898989);
  static const Color newColor14 = Color(0xffB0B0B0);
  static const Color newColor15 = Color(0xff797979);
  static const Color newColor16 = Color(0xffF19D33);
  static const Color newColor17 = Color(0xffFFF8EE);
  static const Color newColor18 = Color(0xffF5F6FF);
  static const Color newColor19 = Color(0xffF2FDF4);
  static const Color newColor20 = Color(0xffF6FFE6);
  static const Color newColor21 = Color(0xffFDF3FF);
  static const Color newColor22 = Color(0xffFFFEEC);
  static const Color newColor23 = Color(0xffBFBFBF);
  static const Color newColor24 = Color(0xff444343);
  static const Color newColor25 = Color(0xffF6E0C4);
  static const Color newColor26 = Color(0xffD4D8F8);
  static const Color newColor27 = Color(0xffC2F5CB);
  static const Color newColor28 = Color(0xffE2F4C3);
  static const Color newColor29 = Color(0xffEFDCF4);
  static const Color newColor30 = Color(0xffF4F1C5);
  static const Color newColor31 = Color(0xff4E4949);
  static const Color newColor32 = Color(0xffA5A3A3);
  static const Color newColor33 = Color(0xff363636);
  static const Color newColor34 = Color(0xffD9D4D4);
  static const Color newColor35 = Color(0xff303334);
  static const Color newColor36 = Color(0xffEDF1F3);
  static const Color newColor37 = Color(0xff6C7278);
  static const Color newColor38 = Color(0xff111111);
  static const Color newColor39 = Color(0xff0F6FDF);
  static const Color newColor40 = Color(0xff645959);
  static const Color newColor41 = Color(0xffEAEAEA);
  static const Color newColor42 = Color(0xff252525);
  static const Color newColor43 = Color(0xffECEDFF);
  static const Color newColor44 = Color(0xff747474);
  static const Color newColor45 = Color(0xff333333);
  static const Color newColor46 = Color(0xff666666);
  static const Color newColor47 = Color(0xff888888);
  static const Color newColor48 = Color(0xffE3FBE4);
  static const Color newColor49 = Color(0xffFCF4E9);
  static const Color newColor50 = Color(0xffEAEAFF);
  static const Color newColor51 = Color(0xffF3F2F8);
  static const Color newColor52 = Color(0xffDDDDDD);
  static const Color newColor53 = Color(0xffF8F9FF);
  static const Color newColor54 = Color(0xff242220);
  static const Color newColor55 = Color(0xff848382);
  static const Color newColor56 = Color(0xff292D32);
  static const Color newColor57 = Color(0xffA9ACB4);
  static const Color newColor58 = Color(0xff9B9696);
  static const Color newColor59 = Color(0xff4975E9);
  static const Color newColor60 = Color(0xffD9D5D5);
  static const Color newColor61 = Color(0xffE9EAF9);
  static const Color newColor62 = Color(0xffF9E8EA);
  static const Color newColor63 = Color(0xffE6F9F0);
  static const Color newColor64 = Color(0xffF9E3FF);
  static const Color newColor65 = Color(0xffC0E3FF);
  static const Color newColor66 = Color(0xffDCE4CC);
  static const Color newColor67 = Color(0xff9A8573);
  static const Color newColor68 = Color(0xff84B8A0);
  static const Color newColor69 = Color(0xffB27FC0);
  static const Color newColor70 = Color(0xff4F8FC2);
  static const Color newColor71 = Color(0xff8F9F6E);
  static const Color newColor72 = Color(0xff9E9898);
  static const Color newColor73 = Color(0xffEAF4FF);
  static const Color newColor74 = Color(0xff5E87F5);
  static const Color newColor75 = Color(0xff7B7878);
  static const Color newColor76 = Color(0xff4F4F4F);
  static const Color newColor77 = Color(0xff828282);
  static const Color newColor78 = Color(0xffBDBDBD);
  static const Color newColor79 = Color(0xffF2F2F2);
  static const Color newColor80 = Color(0xffF6F5FD);
  static const Color newColor81 = Color(0xffF0F8EF);
  static const Color newColor82 = Color(0xffFFF9F1);
  static const Color newColor83 = Color(0xffF3F4F6);
  static const Color newColor84 = Color(0xffE7FFCE);
  static const Color newColor85 = Color(0xffE3FFEF);

  static const appGradient = LinearGradient(
    begin: Alignment(1.00, 0.00),
    end: Alignment(-1, 0),
    colors: [Color(0xFF7A1914), Color(0xFFAA1914)],
  );

  static const radialGradient = RadialGradient(
    colors: [Color(0xFF432C2C), Color(0xFF501C1C00)],
  );

  static List<Color> primaryColors = [
    AppColors.newColor3,
    AppColors.newColor4,
    AppColors.newColor5,
    AppColors.newColor6,
    AppColors.newColor7,
    AppColors.newColor8,
  ];

  static List<Color> secondaryColors = [
    AppColors.newColor17,
    AppColors.newColor18,
    AppColors.newColor19,
    AppColors.newColor20,
    AppColors.newColor21,
    AppColors.newColor22,
  ];

  static List<Color> ternaryColors = [
    AppColors.newColor25,
    AppColors.newColor26,
    AppColors.newColor27,
    AppColors.newColor28,
    AppColors.newColor29,
    AppColors.newColor30,
  ];

  static List<Color> notificationColors = [
    AppColors.newColor48,
    AppColors.newColor49,
    AppColors.newColor50,
    AppColors.newColor51,
  ];

  static List<Color> shareColors = [
    AppColors.newColor62,
    AppColors.newColor63,
    AppColors.newColor64,
    AppColors.newColor65,
    AppColors.newColor66,
  ];

  static List<Color> shareTextColors = [
    AppColors.newColor67,
    AppColors.newColor68,
    AppColors.newColor69,
    AppColors.newColor70,
    AppColors.newColor71,
  ];

  static List<Color> tagColors = [
    AppColors.newColor80,
    AppColors.newColor81,
    AppColors.newColor82,
    AppColors.newColor83,
    AppColors.newColor84,
    AppColors.newColor85,
  ];
}
