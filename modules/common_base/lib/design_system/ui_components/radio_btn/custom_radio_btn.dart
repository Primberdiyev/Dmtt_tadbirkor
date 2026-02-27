import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CustomRadioBtn extends StatefulWidget {
  const CustomRadioBtn({
    super.key,
    required this.onTap,
    required this.isSelected,
  });

  final VoidCallback onTap;
  final ValueNotifier<bool> isSelected;

  @override
  State<CustomRadioBtn> createState() => _CustomRadioBtnState();
}

class _CustomRadioBtnState extends State<CustomRadioBtn> {
  @override
  void dispose() {
    widget.isSelected.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    return ValueListenableBuilder(
      valueListenable: widget.isSelected,
      builder: (
        BuildContext context,
        bool value,
        Widget? child,
      ) {
        return GestureDetector(
          onTap: () {
            widget.onTap();
            widget.isSelected.value = !widget.isSelected.value;
          },
          child: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: colors.radioBtnColors.radioBtnBdr,
                width: 3,
              ),
            ),
            child: value
                ? Container(
                    margin: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors.radioBtnColors.selectedRadioBg,
                    ),
                  )
                : SizedBox(),
          ),
        );
      },
    );
  }
}
