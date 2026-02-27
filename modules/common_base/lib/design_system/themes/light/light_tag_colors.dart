import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class LightTagColors extends TagColors {
  @override
  Color get borderlessDefaultBorder => DmttThemeColors.transparent;

  @override
  Color get borderlessDefaultBg => DmttThemeColors.white;

  @override
  Color get borderlessErrorBorder => DmttThemeColors.transparent;

  @override
  Color get borderlessErrorBg => DmttThemeColors.white;

  @override
  Color get borderlessInfoBorder => DmttThemeColors.transparent;

  @override
  Color get borderlessInfoBg => DmttThemeColors.white;

  @override
  Color get borderlessSuccessBorder => DmttThemeColors.transparent;

  @override
  Color get borderlessSuccessBg => DmttThemeColors.white;

  @override
  Color get borderlessWarningBorder => DmttThemeColors.transparent;

  @override
  Color get borderlessWarningBg => DmttThemeColors.white;

  @override
  Color get invertedDefaultBorder => DmttThemeColors.transparent;

  @override
  Color get invertedDefaultBg => DmttThemeColors.greyScale600.withValues(
        alpha: 0.12,
      );

  @override
  Color get invertedErrorBorder => DmttThemeColors.transparent;

  @override
  Color get invertedErrorBg => DmttThemeColors.sunsetOrange.withValues(
        alpha: 0.12,
      );

  @override
  Color get invertedInfoBorder => DmttThemeColors.transparent;

  @override
  Color get invertedInfoBg => DmttThemeColors.green.withValues(
        alpha: 0.8,
      );

  @override
  Color get invertedSuccessBorder => DmttThemeColors.transparent;

  @override
  Color get invertedSuccessBg => DmttThemeColors.orange.withValues(
        alpha: 0.12,
      );

  @override
  Color get invertedWarningBorder => DmttThemeColors.transparent;

  @override
  Color get invertedWarningBg => DmttThemeColors.jonquilYellow.withValues(
        alpha: 0.12,
      );

  @override
  Color get outDefaultBorder => DmttThemeColors.greyScale600;

  @override
  Color get outDefaultBg => DmttThemeColors.white;

  @override
  Color get outErrorBorder => DmttThemeColors.sunsetOrange;

  @override
  Color get outErrorBg => DmttThemeColors.white;

  @override
  Color get outInfoBorder => DmttThemeColors.primary500;

  @override
  Color get outInfoBg => DmttThemeColors.white;

  @override
  Color get outSuccessBorder => DmttThemeColors.primary500;

  @override
  Color get outSuccessBg => DmttThemeColors.white;

  @override
  Color get outWarningBorder => DmttThemeColors.jonquilYellow;

  @override
  Color get outWarningBg => DmttThemeColors.white;

  @override
  Color get solidDefaultBorder => DmttThemeColors.transparent;

  @override
  Color get solidDefaultBg => DmttThemeColors.greyScale600;

  @override
  Color get solidErrorBorder => DmttThemeColors.transparent;

  @override
  Color get solidErrorBg => DmttThemeColors.sunsetOrange;

  @override
  Color get solidInfoBorder => DmttThemeColors.transparent;

  @override
  Color get solidInfoBg => DmttThemeColors.primary500;

  @override
  Color get solidSuccessBorder => DmttThemeColors.transparent;

  @override
  Color get solidSuccessBg => DmttThemeColors.primary500;

  @override
  Color get solidWarningBorder => DmttThemeColors.transparent;

  @override
  Color get solidWarningBg => DmttThemeColors.jonquilYellow.withValues(
        alpha: 0.12,
      );
}
