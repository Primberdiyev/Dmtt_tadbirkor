import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

class OnboardingItem extends StatelessWidget {
  const OnboardingItem({
    super.key,
    required this.title,
    required this.subtitle,
    required this.pathToImage,
  });
  final String title;
  final String subtitle;
  final SvgGenImage pathToImage;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.themes.textStyles;
    final colors = context.themes.colors;
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Expanded(
          child: pathToImage.svg(
            height: 367.h,
            width: 427.w,
            fit: BoxFit.scaleDown,
          ),
        ),
        GradientText(
          title,
          gradientDirection: GradientDirection.rtl,
          style: textStyles.heading.head1,
          colors: [
            colors.onboardingTitleColors.onboardingTitleLeftColor,
            colors.onboardingTitleColors.onboardingTitleRightColor,
          ],
        ),
        Padding(
          padding: EdgeInsets.only(
            left: 24.w,
            right: 24.w,
            top: 16.h,
          ),
          child: Text(
            subtitle,
            textAlign: TextAlign.center,
            style: textStyles.body.mXLBody18,
          ),
        ),
      ],
    );
  }
}
