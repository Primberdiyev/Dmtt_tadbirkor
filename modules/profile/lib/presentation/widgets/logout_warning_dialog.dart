import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:orders/orders.dart';
import 'package:profile/profile.dart';

class LogoutWarningDialog {
  static Future<void> showDialog(BuildContext context, ProfileRouter router) {
    final locale = context.appLocale;
    final theme = context.themes;
    final textStyles = theme.textStyles;
    final colors = theme.colors;
    return showCupertinoModalBottomSheet(
      enableDrag: false,
      context: context,
      topRadius: Radius.circular(44),
      builder: (_) {
        return SafeArea(
          child: Material(
            color: colors.backgroundColors.scaffoldColor,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 24.h),
                  child: Text(
                    locale.logOut,
                    style: textStyles.heading.head4.copyWith(
                      color: colors.textColors.rejectedColor,
                    ),
                  ),
                ),
                CustomDivider(
                  indent: 1,
                  endIndent: 1,
                  thickness: 1,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 24.h,
                  ),
                  child: Text(
                    locale.leaveApp,
                    style: textStyles.heading.head5,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    DmttTextButton(
                      height: 58,
                      width: 184,
                      onPressed: () => Navigator.pop(context),
                      foregroundColor: colors.textColors.whiteTextColor,
                      text: Text(
                        locale.no,
                        style: textStyles.body.bLBody16.copyWith(
                          color: colors.button.bgPrimary,
                        ),
                      ),
                      buttonColor: colors.backgroundColors.cancelButton,
                    ),
                    DmttTextButton(
                      height: 58,
                      width: (context.layoutSize.width - 60) / 2,
                      onPressed: () {
                        context.read<ProfileBloc>().add(LogoutUserEvent());
                        context.read<OrdersBloc>().add(DeleteAllOrdersEvent());
                        router.navigateToSplash(context);
                      },
                      foregroundColor: colors.textColors.whiteTextColor,
                      text: Text(
                        locale.yes,
                        style: textStyles.body.bLBody16.copyWith(
                          color: colors.textColors.whiteTextColor,
                        ),
                      ),
                      buttonColor: colors.textColors.rejectedColor,
                    ),
                  ],
                ),
                SizedBox(
                  height: 36.h,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
