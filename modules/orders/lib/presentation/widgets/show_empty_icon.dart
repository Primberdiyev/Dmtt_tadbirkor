import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:orders/orders.dart';

class ShowEmptyIcon extends StatelessWidget {
  const ShowEmptyIcon({
    super.key,
    this.status,
    this.text,
  });
  final OrderStatuses? status;
  final String? text;

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final textStyles = theme.textStyles;
    final locale = context.locale;
    final myStatus = status;
    String emptyText = '';
    if ( myStatus != null) {
      if (myStatus.isAccepted) {
        emptyText = locale.noAcceptedOrders;
      } else if (myStatus.isInProgress) {
        emptyText = locale.noActiveOrders;
      } else {
        emptyText = locale.noRejectedOrders;
      }
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(
          height: 125,
        ),
        Assets.icons.uiElements.emptyOrder.svg(),
        Padding(
          padding: const EdgeInsets.only(top: 40, bottom: 12),
          child: Text(
            locale.empty,
            style: textStyles.heading.head4,
          ),
        ),
        Text(
          (text?.isNotEmpty ?? false) ? (text ?? '') : emptyText,
          textAlign: TextAlign.center,
          style: textStyles.heading.head6.copyWith(
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
