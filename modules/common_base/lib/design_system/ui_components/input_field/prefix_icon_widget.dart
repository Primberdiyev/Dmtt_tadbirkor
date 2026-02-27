import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class PrefixIconWidget extends StatefulWidget {
  const PrefixIconWidget({
    super.key,
    this.dropdownItemsImages,
    this.selectedImagePath,
    this.onDropdownChanged,
    this.dropdownArrowIconPath,
    this.iconPath,
    this.getIconColor,
    this.imagePath,
    required this.hasText,
  });

  final List<SvgGenImage>? dropdownItemsImages;
  final SvgGenImage? selectedImagePath;
  final ValueChanged<SvgGenImage?>? onDropdownChanged;
  final SvgGenImage? dropdownArrowIconPath;
  final SvgGenImage? iconPath;
  final Color? Function()? getIconColor;
  final bool hasText;
  final AssetGenImage? imagePath;

  @override
  State<PrefixIconWidget> createState() => _PrefixIconWidgetState();
}

class _PrefixIconWidgetState extends State<PrefixIconWidget> {
  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final themeInputField = theme.colors.inputField;
    if (widget.dropdownItemsImages != null) {
      final iconColor = widget.hasText
          ? themeInputField.iconNotEmptyField
          : themeInputField.iconEmptyField;

      return DropdownButton<SvgGenImage>(
        value: widget.selectedImagePath,
        underline: SizedBox.shrink(),
        icon: Padding(
          padding: EdgeInsets.only(
            left: 8,
          ),
          child: widget.dropdownArrowIconPath?.svg(
            width: 10,
            colorFilter: ColorFilter.mode(
              iconColor,
              BlendMode.srcIn,
            ),
          ),
        ),
        items: widget.dropdownItemsImages?.map((item) {
          return DropdownMenuItem(
            value: item,
            child: item.svg(
              height: 20,
              width: 24,
              fit: BoxFit.contain,
            ),
          );
        }).toList(),
        onChanged: widget.onDropdownChanged,
      );
    } else if (widget.iconPath != null) {
      return widget.iconPath?.svg(
            height: 20,
            width: 20,
            fit: BoxFit.contain,
            colorFilter: ColorFilter.mode(
              widget.getIconColor?.call() ?? DmttThemeColors.greyScale500,
              BlendMode.srcIn,
            ),
          ) ??
          SizedBox.shrink();
    } else if (widget.imagePath != null) {
      return widget.imagePath?.image(
            height: 20,
            width: 20,
            fit: BoxFit.contain,
          ) ??
          SizedBox.shrink();
    } else {
      return const SizedBox.shrink();
    }
  }
}
