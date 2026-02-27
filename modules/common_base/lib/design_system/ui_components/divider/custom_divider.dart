import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({
    super.key,
    required this.indent,
    required this.endIndent,
    required this.thickness,
  });

  final double indent;
  final double endIndent;
  final double thickness;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors.dividerColor;
    return Divider(
      indent: indent,
      thickness: thickness,
      endIndent: endIndent,
      color: colors.dividerColor,
    );
  }
}
