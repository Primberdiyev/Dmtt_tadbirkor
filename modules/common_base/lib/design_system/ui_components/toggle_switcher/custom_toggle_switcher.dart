import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CustomToggleSwitcher extends StatefulWidget {
  const CustomToggleSwitcher({
    super.key,
    required this.onTap,
    required this.onChanged,
    required this.initialValue,
  });

  final VoidCallback onTap;
  final ValueChanged<bool> onChanged;
  final bool initialValue;

  @override
  State<CustomToggleSwitcher> createState() => _CustomToggleSwitcherState();
}

class _CustomToggleSwitcherState extends State<CustomToggleSwitcher> {
  late bool isChecked = widget.initialValue;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    return GestureDetector(
      onTap: () {
        setState(() {
          isChecked = !isChecked;
        });
        widget.onChanged(isChecked);
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        width: 44,
        height: 24,
        decoration: BoxDecoration(
          color: isChecked
              ? colors.toggleColor.tgEnableBg
              : colors.toggleColor.tglDisableBg,
          borderRadius: BorderRadius.circular(1000),
        ),
        alignment: isChecked ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          margin: EdgeInsets.all(2),
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: colors.traditionalElementBgColors.light,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}
