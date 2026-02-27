import 'package:flutter/material.dart';

class NavBarItem extends StatelessWidget {
  final Widget passiveIconPath;
  final Widget activeIconPath;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final double width;
  final double height;
  final TextStyle activeTextStyle;
  final TextStyle passiveTextStyle;
  final double spacing;

  const NavBarItem({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    required this.passiveIconPath,
    required this.activeIconPath,
    required this.activeTextStyle,
    required this.passiveTextStyle,
    this.width = 24,
    this.height = 24,
    this.spacing = 2,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: 16,
          top: 8,
          left: 16,
          right: 16,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            selected ? activeIconPath : passiveIconPath,
            SizedBox(
              height: spacing,
            ),
            Text(
              label,
              style: selected ? activeTextStyle : passiveTextStyle,
            ),
          ],
        ),
      ),
    );
  }
}
