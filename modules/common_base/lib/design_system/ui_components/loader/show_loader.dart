import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ShowLoader extends StatelessWidget {
  const ShowLoader({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final iconColors = colors.iconColors;
    return Center(
      child: CircularProgressIndicator(
        color: iconColors.loaderColor,
      ),
    );
  }
}
