import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class MenuTile extends StatelessWidget {
  const MenuTile({
    super.key,
    required this.iconPath,
    required this.text,
    this.rightText,
    this.suffixWidget,
    this.isShowSuffixWidget = false,
    this.onTap,
  });

  final SvgGenImage iconPath;
  final String text;
  final String? rightText;
  final Widget? suffixWidget;
  final bool isShowSuffixWidget;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final colors = theme.colors;
    final textStyles = theme.textStyles;

    final color = ((suffixWidget == null && isShowSuffixWidget)
        ? colors.textColors.rejectedColor
        : colors.iconColors.arrowBackIcon);

    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          iconPath.svg(
            height: 28.h,
            width: 28.w,
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
          ),
          SizedBox(width: 20.w),
          Text(
            text,
            style: textStyles.body.sbXLBody18.copyWith(color: color),
          ),
          const Spacer(),
          if (rightText != null) ...[
            Text(
              rightText!,
              style: textStyles.body.sbXLBody18,
            ),
            SizedBox(width: 20.w),
          ],
          isShowSuffixWidget
              ? (suffixWidget ?? const SizedBox.shrink())
              : Assets.icons.light.border.arrowRight2.svg(
                  colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                ),
        ],
      ),
    );
  }
}
