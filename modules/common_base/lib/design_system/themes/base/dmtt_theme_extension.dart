import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class DmttThemeExtension extends ThemeExtension<DmttThemeExtension> {
  const DmttThemeExtension({
    required this.colors,
    required this.textStyles,
  });

  final AppThemeColors colors;
  final AppThemeTextStyles textStyles;

  @override
  ThemeExtension<DmttThemeExtension> copyWith({
    AppThemeColors? colors,
    AppThemeTextStyles? textStyles,
  }) =>
      DmttThemeExtension(
        colors: colors ?? this.colors,
        textStyles: textStyles ?? this.textStyles,
      );

  @override
  ThemeExtension<DmttThemeExtension> lerp(
    covariant ThemeExtension<DmttThemeExtension>? other,
    double t,
  ) {
    if (other is! DmttThemeExtension) return this;
    return DmttThemeExtension(
      colors: colors,
      textStyles: textStyles,
    );
  }
}
