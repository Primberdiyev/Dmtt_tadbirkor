import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CustomDropDown extends StatelessWidget {
  const CustomDropDown({
    super.key,
    required this.onTap,
    required this.isIconDropDwn,
    required this.text,
    required this.itemCount,
  });

  final VoidCallback onTap;
  final bool isIconDropDwn;
  final int itemCount;
  final List<String> text;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors.dropDownColors;
    final textStyle = context.themes.textStyles.body;
    return Container(
      decoration: BoxDecoration(
        color: color.dropDownBg,
        borderRadius: BorderRadius.circular(
          20,
        ),
      ),
      child: ListView.separated(
        itemCount: itemCount,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              onTap;
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 16,
                horizontal: 20,
              ),
              child: isIconDropDwn
                  ? Row(
                      children: [
                        Icon(
                          Icons.check_box,
                          color: color.dropDownIcon,
                        ),
                        SizedBox(
                          width: 12,
                        ),
                        Text(
                          text[index],
                          style: textStyle.bMBody14,
                        ),
                      ],
                    )
                  : Text(
                      text[index],
                      style: textStyle.bMBody14,
                    ),
            ),
          );
        },
        separatorBuilder: (BuildContext context, int index) {
          return Divider(
            indent: 20,
            endIndent: 20,
            thickness: 1,
            color: color.dropDwnDvdr,
          );
        },
      ),
    );
  }
}
