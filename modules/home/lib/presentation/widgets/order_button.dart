import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';
import 'package:orders/orders.dart';

class OrderButton extends StatefulWidget {
  const OrderButton({
    super.key,
    required this.orders,
    required this.isLoading,
  });
  final List<ProductEntity> orders;
  final bool isLoading;

  @override
  State<OrderButton> createState() => _OrderButtonState();
}

class _OrderButtonState extends State<OrderButton> {
  void _showCustomCalendarDialog({
    required List<DateTime?> selectedDates,
    required BuildContext context,
    required List<ProductEntity> orders,
  }) async {
    final parentContext = context;
    await showDialog<List<DateTime?>>(
      context: context,
      builder: (BuildContext context) {
        return CalendarDialogContent(
          order: orders,
          sendOrderFunction: (orders, date) {
            parentContext.read<OrdersBloc>().add(
                  SendOrdersEvent(products: orders, dateTime: date),
                );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final colors = theme.colors;
    final textStyles = theme.textStyles;
    final locale = context.locale;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        BlocBuilder<HomeBloc, HomeState>(
          buildWhen: (previous, current) =>
              previous.selectedDates != current.selectedDates,
          builder: (context, state) {
            return DmttTextButton(
              isLoading: widget.isLoading,
              width: context.layoutSize.width - 48,
              height: 58.h,
              verticalPadding: 0,
              horizontalPadding: 0,
              onPressed: () => _showCustomCalendarDialog(
                selectedDates: state.selectedDates,
                context: context,
                orders: widget.orders,
              ),
              foregroundColor: colors.textColors.whiteTextColor,
              text: Text(
                locale.order,
                style: textStyles.body.bLBody16.copyWith(
                  color: colors.textColors.whiteTextColor,
                ),
              ),
              buttonColor: colors.button.bgPrimary,
            );
          },
        ),
      ],
    );
  }
}
