import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';

class ShowErrorText extends StatelessWidget {
  const ShowErrorText({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.homeLocale;
    final textStyles = context.themes.textStyles;
    final colors = context.themes.colors;
    return Center(
      child: Text(
        locale.noData,
        style: textStyles.heading.head6
            .copyWith(color: colors.textColors.rejectedColor),
      ),
    );
  }
}
