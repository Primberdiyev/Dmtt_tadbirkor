import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';

class CongratsDialog extends StatelessWidget {
  const CongratsDialog({
    super.key,
    required this.function,
  });
  final Function function;

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final colors = theme.colors;
    final textStyles = theme.textStyles;
    final locale = context.homeLocale;
    return Dialog(
      backgroundColor: colors.backgroundColors.scaffoldColor,
      insetPadding: EdgeInsets.all(32),
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Assets.images.congrats.image(
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.only(
                top: 32,
                bottom: 16,
              ),
              child: Text(
                locale.congrats,
                style: textStyles.heading.head4.copyWith(
                  color: colors.button.bgPrimary,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                left: 32,
                right: 32,
                bottom: 32,
              ),
              child: Text(
                textAlign: TextAlign.center,
                locale.orderSent,
                style: textStyles.body.bLBody16,
              ),
            ),
            DmttTextButton(
              height: 58,
              width: 276,
              verticalPadding: 0,
              horizontalPadding: 0,
              onPressed: () {
                function.call();
                Navigator.pop(context);
              },
              foregroundColor: colors.textColors.whiteTextColor,
              text: Text(locale.ok),
              buttonColor: colors.button.bgPrimary,
            )
          ],
        ),
      ),
    );
  }
}
