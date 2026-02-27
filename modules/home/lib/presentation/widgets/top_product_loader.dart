import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class TopProductLoader extends StatelessWidget {
  const TopProductLoader({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;

    return Container(
      padding: EdgeInsets.only(
        bottom: 14.h,
        top: 14.h,
      ),
      decoration: BoxDecoration(
        color: colors.backgroundColors.scaffoldColor,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          Container(
            height: 58,
            width: 48,
            decoration: BoxDecoration(
              color: colors.backgroundColors.topProductBacground,
            ),
            child: Lottie.asset(
              Assets.animations.imageLoader,
            ),
          ),
        ],
      ),
    );
  }
}
