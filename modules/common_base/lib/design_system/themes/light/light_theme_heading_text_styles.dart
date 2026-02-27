import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class LightThemeHeadingTextStyles extends DmttThemeHeadingTextStyles {
  const LightThemeHeadingTextStyles();
  @override
  TextStyle get head1 => TextStyle(
        color: DmttThemeColors.greyScale900,
        fontFamily: fontFamily,
        fontSize: 48.sp,
        fontWeight: FontWeight.w700,
      );

  @override
  TextStyle get head2 => TextStyle(
        color: DmttThemeColors.greyScale900,
        fontFamily: fontFamily,
        fontSize: 40.sp,
        fontWeight: FontWeight.w700,
      );

  @override
  TextStyle get head3 => TextStyle(
        color: DmttThemeColors.greyScale900,
        fontFamily: fontFamily,
        fontSize: 32.sp,
        fontWeight: FontWeight.w700,
      );

  @override
  TextStyle get head4 => TextStyle(
        color: DmttThemeColors.greyScale900,
        fontFamily: fontFamily,
        fontSize: 24.sp,
        fontWeight: FontWeight.w700,
      );

  @override
  TextStyle get head5 => TextStyle(
        color: DmttThemeColors.greyScale900,
        fontFamily: fontFamily,
        fontSize: 20.sp,
        fontWeight: FontWeight.w700,
      );

  @override
  TextStyle get head6 => TextStyle(
        color: DmttThemeColors.greyScale900,
        fontFamily: fontFamily,
        fontSize: 18.sp,
        fontWeight: FontWeight.w700,
      );
}
