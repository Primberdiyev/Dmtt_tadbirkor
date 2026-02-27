import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

abstract class BaseButton extends StatelessWidget {
  const BaseButton({
    required this.onPressed,
    required this.borderRadius,
    required this.buttonColor,
    required this.horizontalPadding,
    required this.verticalPadding,
    required this.height,
    required this.width,
    required this.foregroundColor,
    this.borderWith,
    this.borderColor,
    this.disabledColor,
    this.overlayColor,
    this.state = ButtonState.enabled,
    this.elevation,
    this.isLoading = false,
    super.key,
  });
  final VoidCallback? onPressed;
  final ButtonState state;
  final Color buttonColor;
  final Color? foregroundColor;
  final double horizontalPadding;
  final double verticalPadding;
  final double borderRadius;
  final Color? borderColor;
  final Color? disabledColor;
  final Color? overlayColor;
  final double height;
  final double width;
  final double? elevation;
  final bool isLoading;
  final double? borderWith;

  Widget buildChild(BuildContext context, Widget child) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        onPressed:
            (isLoading || state == ButtonState.disabled) ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          foregroundColor: foregroundColor,
          elevation: elevation,
          padding: EdgeInsets.symmetric(
            horizontal: isLoading ? 0 : horizontalPadding,
            vertical: isLoading ? 0 : verticalPadding,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            side: BorderSide(
              color: borderColor ?? buttonColor,
              width: borderWith ?? 1,
            ),
          ),
        ).copyWith(
          overlayColor: WidgetStateProperty.all(overlayColor),
        ),
        child: isLoading
            ? Center(
                child: SizedBox(
                  height: 30.h,
                  width: 30.w,
                  child: ShowLoader(),
                ),
              )
            : child,
      ),
    );
  }
}
