import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:profile/profile.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.appLocale;
    final theme = context.themes;
    final textStyles = theme.textStyles;
    final colors = theme.colors;
    return Row(
      children: [
        Assets.icons.uiElements.logo.svg(
          height: 28.h,
          width: 28.w,
        ),
        SizedBox(
          width: 16.w,
        ),
        Text(
          locale.profile,
          style: textStyles.heading.head4,
        ),
        Spacer(),
        Assets.icons.light.outline.moreCircle.svg(
          height: 28.h,
          width: 28.w,
          colorFilter: ColorFilter.mode(
            colors.dropDownColors.dropDownIcon,
            BlendMode.srcIn,
          ),
        ),
      ],
    );
  }
}
