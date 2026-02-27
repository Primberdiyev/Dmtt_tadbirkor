import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class AppSnackBarService {
  static void showText(BuildContext context, String? message, {Color? color}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor:
            color ?? context.themes.colors.backgroundColors.attendanceCount,
        content: Text(message ?? ''),
      ),
    );
  }
}
