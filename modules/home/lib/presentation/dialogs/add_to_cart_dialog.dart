import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:home/home.dart';

class AddToCartDialog extends StatefulWidget {
  const AddToCartDialog({
    super.key,
    required this.productModel,
    required this.function,
  });
  final ProductEntity productModel;
  final Function(ProductEntity orderModel) function;

  @override
  State<AddToCartDialog> createState() => _AddToCartDialogState();
}

class _AddToCartDialogState extends State<AddToCartDialog> {
  final TextEditingController controller = TextEditingController();
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final colors = theme.colors;
    final locale = context.homeLocale;
    final textStyles = theme.textStyles;

    return Dialog(
      backgroundColor: colors.backgroundColors.scaffoldColor,
      insetPadding: EdgeInsets.all(32),
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: EdgeInsets.only(
                top: 40.h,
                bottom: 32.h,
              ),
              height: 160.h,
              width: 160.w,
              decoration: BoxDecoration(
                color: colors.backgroundColors.productBackgroundColor,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: BuildCachedImage(
                imageUrl: widget.productModel.imageUrl,
                height: 160.h,
                width: 160.w,
              ),
            ),
            SizedBox(width: 16.w),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  locale.enterAmount,
                  style: textStyles.heading.head4.copyWith(
                    color: colors.button.bgPrimary,
                  ),
                ),
                SizedBox(height: 32.h),
                Center(
                  child: CustomInputField(
                    controller: controller,
                    textAlign: TextAlign.center,
                    textStyle: textStyles.heading.head4,
                    textInputType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                  ),
                ),
                SizedBox(height: 16.h),
                DmttTextButton(
                  height: 50.h,
                  width: 276,
                  verticalPadding: 0,
                  horizontalPadding: 0,
                  onPressed: () {
                    final number = int.tryParse(controller.text);
                    if (number == null || number < 0) {
                      AppSnackBarService.showText(
                        context,
                        locale.enterValidNumber,
                        color: colors.textColors.rejectedColor,
                      );
                      controller.clear();
                    }
                    {
                      final ProductEntity orderModel =
                          widget.productModel.copyWith(count: number);
                      widget.function.call(orderModel);
                      Navigator.pop(context);
                    }
                  },
                  foregroundColor: colors.textColors.whiteTextColor,
                  text: Text(locale.ok),
                  buttonColor: colors.button.bgPrimary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
