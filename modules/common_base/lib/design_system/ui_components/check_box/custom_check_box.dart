import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CustomCheckBox extends StatefulWidget {
  const CustomCheckBox({
    super.key,
    required this.onChanged,
    required this.initialValue,
  });

  final ValueChanged<bool> onChanged;
  final bool initialValue;

  @override
  State<CustomCheckBox> createState() => _CustomCheckBoxState();
}

class _CustomCheckBoxState extends State<CustomCheckBox> {
  late bool isChecked = widget.initialValue;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final assets = Assets.icons.uiElements;
    return GestureDetector(
      onTap: () {
        setState(() {
          isChecked = !isChecked;
        });
        widget.onChanged(isChecked);
      },
      child: Container(
        width: 20,
        height: 20,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: colors.checkBoxColors.checkBoxBdr,
            width: 2,
          ),
          color: isChecked
              ? colors.checkBoxColors.checkedBg
              : colors.backgroundColors.scaffoldColor,
        ),
        child: isChecked
            ? assets.check.svg(
                fit: BoxFit.scaleDown,
                colorFilter: ColorFilter.mode(
                  colors.traditionalElementBgColors.light,
                  BlendMode.srcIn,
                ),
              )
            : null,
      ),
    );
  }
}
