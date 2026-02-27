import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class SuffixIconWidget extends StatelessWidget {
  const SuffixIconWidget({
    super.key,
    required this.suffixIconPath,
    required this.obscureText,
    required this.isFocused,
    required this.hasText,
    required this.getIconFunction,
    this.onSuffixIconTapped,
  });
  final SvgGenImage? suffixIconPath;
  final bool? obscureText;
  final bool isFocused;
  final bool hasText;
  final VoidCallback? onSuffixIconTapped;
  final Color? Function()? getIconFunction;

  @override
  Widget build(BuildContext context) {
    if (suffixIconPath != null) {
      return IconButton(
        onPressed: onSuffixIconTapped,
        icon: suffixIconPath?.svg(
              height: 20,
              width: 20,
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                getIconFunction?.call() ?? DmttThemeColors.greyScale500,
                BlendMode.srcIn,
              ),
            ) ??
            SizedBox.shrink(),
      );
    } else if (obscureText == true) {
      return IconButton(
        onPressed: onSuffixIconTapped,
        icon: Icon(
          Icons.visibility_off,
        ),
        color: getIconFunction?.call() ?? DmttThemeColors.greyScale500,
      );
    } else if (obscureText == false) {
      return IconButton(
        onPressed: onSuffixIconTapped,
        icon: Icon(
          Icons.visibility,
        ),
        color: getIconFunction?.call() ?? DmttThemeColors.greyScale500,
      );
    }
    return const SizedBox.shrink();
  }
}
