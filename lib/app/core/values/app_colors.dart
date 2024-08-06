import 'package:document_management_system/app/core/utils/material_color_generator.dart';
import 'package:flutter/material.dart';

abstract class AppColors {
  static const Color pageBackground = Color(0xFFFAFBFD);
  static const Color statusBarColor = Color(0xFF38686A);
  static const Color appBarColor = Color(0xFF38686A);
  static const Color appBarIconColor = Color(0xFFFFFFFF);
  static const Color appBarTextColor = Color(0xFFFFFFFF);

  static const Color centerTextColor = Colors.grey;
  static MaterialColor colorPrimarySwatch = MaterialColorGenerator.from(AppColors.color3);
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
  static const Color chatColor_1 = Color(0xffCBEEFF);
  static const Color chatColor_2 = Color(0xffEFEFEF);
  static const Color chatColor_3 = Color(0xff444649);
  static const Color chatColor_4 = Color(0xffA4A4A4);
  static const Color textColor = Color(0xff111111);
  static const Color textColor_2 = Color(0xff6B6B6B);
  static const Color textColor_3 = Color(0xff494949);
  static const Color textColor_4 = Color(0xffDEDEDE);
  static const Color textColor_5 = Color(0xffDBDBDB);
  static const Color textColor_6 = Color(0xff9A9A9A);
  static const Color textColor_7 = Color(0xffEAEAEA);
  static const Color textColor_8 = Color(0xffF1F1F1);
  static const Color textColor_9 = Color(0xffF20C0C);
  static const Color textColor_10 = Color(0xffD9D9D9);
  static const Color textColor_11 = Color(0xffDF0F0F0);
  static const Color textColor_12 = Color(0xffD7D7D7);
  static const Color textColor_13 = Color(0xffB6B6B6);
  static const Color textColor_14 = Color(0xff797979);
  static const Color textColor_15 = Color(0xff7D7D7D);
  static const Color textColor_60 = Color(0xff7A7A7A);
  static const Color bg_1 = Color(0xffF9F9F9);
  static const Color bg_2 = Color(0xff48C51C);
  static const Color purpleColor = Color(0xff7639ff);
  static const Color textfield_Bg = Color(0xffe3e3e3);
  static const Color halfGrey = Color(0xffE0E0E0);

  static const Color newColor0 = Color(0xffECECEC);
  static const Color newColor1 = Color(0xffAA1914);
  static const Color newColor2 = Color(0xffAAAAAA);
  static const Color newColor3 = Color(0xffD69E45);
  static const Color newColor4 = Color(0xffF00000);
  static const Color newColor5 = Color(0xff4DAF2A);
  static const Color newColor6 = Color(0xffBCBCBC);
  static const Color newColor7 = Color(0xffD1D1D1);
  static const Color newColor8 = Color(0xffFFB906);
  static const Color newColor9 = Color(0xff8A8A8A);
  static const Color newColor10 = Color(0xffADADAD);
  static const Color newColor11 = Color(0xffF2F2F2);
  static const Color newColor12 = Color(0xff838383);
  static const Color newColor13 = Color(0xffC3C3C3);
  static const Color newColor14 = Color(0xffEF2A2A);
  static const Color newColor15 = Color(0xff2DCE28);
  static const Color newColor16 = Color(0xffD9D9D9);
  static const Color newColor17 = Color(0xff171717);
  static const Color newColor18 = Color(0xff929292);
  static const Color newColor19 = Color(0xff7D1914);
  static const Color newColor20 = Color(0xffF4F4F4);
  static const Color newColor21 = Color(0xffD2D2D2);
  static const Color newColor22 = Color(0xff1A1A1A);
  static const Color newColor23 = Color(0xff29AA14);
  static const Color newColor24 = Color(0xffA91914);
  static const Color newColor25 = Color(0xffAFAFAF);
  static const Color newColor26 = Color(0xffF9F9F9);
  static const Color newColor27 = Color(0xff891914);
  static const Color newColor28 = Color(0xffFFE1E0);
  static const Color newColor29 = Color(0xffD4D4D4);
  static const Color newColor30 = Color(0xffF0F0F0);
  static const Color newColor31 = Color(0xffE4E4E4);
  static const Color newColor32 = Color(0xff838282);
  static const Color newColor33 = Color(0xff6C6C6C);
  static const Color newColor34 = Color(0xffC5C5C5);
  static const Color newColor35 = Color(0xffF3F3F3);
  static const Color newColor36 = Color(0xff888888);
  static const Color newColor37 = Color(0xff7A1914);
  static const Color newColor38 = Color(0xff535353);
  static const Color newColor39 = Color(0xff979797);
  static const Color newColor40 = Color(0xff7B1914);
  static const Color newColor41 = Color(0xff199505);
  static const Color newColor42 = Color(0xffA7A7A7);
  static const Color newColor43 = Color(0xff5D5D5D);
  static const Color newColor44 = Color(0xff282828);
  static const Color newColor45 = Color(0xff8B1914);
  static const Color newColor46 = Color(0xffD9FFE6);
  static const Color newColor47 = Color(0xff0A9E3E);

  static const Color color1 = Color(0xffA3A8BE);
  static const Color color2 = Color(0xffADB1C4);
  static const Color color3 = Color(0xff243063);
  static const Color color4 = Color(0xff171A1F);
  static const Color color5 = Color(0xff16214D);
  static const Color color6 = Color(0xffE6E7F6);
  static const Color color7 = Color(0xff384371);
  static const Color color8 = Color(0xffEA3939);
  static const Color color9 = Color(0xff1E1E20);
  static const Color color10 = Color(0xff2D3869);
  static const Color color11 = Color(0xffAAABB6);
  static const Color color12 = Color(0xff2E3A6A);
  static const Color color13 = Color(0xff262B49);
  static const Color color14 = Color(0xffE83A39);
  static const Color color15 = Color(0xff263266);
  static const Color color16 = Color(0xff696969);
  static const Color color17 = Color(0xff2D3559);
  static const Color color18 = Color(0xffE5E6F8);
  static const Color color19 = Color(0xff1F1E42);
  static const Color color20 = Color(0xff31395B);
  static const Color color21 = Color(0xff364171);
  static const Color color22 = Color(0xffBDC3C7);
  static const Color color23 = Color(0xff323D6C);
  static const Color color24 = Color(0xff050B28);
  static const Color color25 = Color(0xff3F4A77);
  static const Color color26 = Color(0xffE5E7F8);
  static const Color color27 = Color(0xffBFC3C6);
  static const Color color28 = Color(0xffF6ACAB);

  static const appGradient = LinearGradient(
    begin: Alignment(1.00, 0.00),
    end: Alignment(-1, 0),
    colors: [Color(0xFF7A1914), Color(0xFFAA1914)],
  );
// static  appdGradient = LinearGradient(
//   begin: Alignment(0.00, -1.00),
//   end: Alignment(0, 1),
//   colors: [Colors.black.withOpacity(0), Colors.black],
// );
}
