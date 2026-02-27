import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';

class LimitedProducts extends StatelessWidget {
  const LimitedProducts({
    super.key,
    required this.scrollController,
  });
  final ScrollController scrollController;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      buildWhen: (previous, current) => previous != current,
      builder: (context, state) {
        if (state.getLimitedItemsStatus.isSuccess ||
            state.limitedItems.isNotEmpty) {
          return SizedBox(
            height: 380.h,
            child: ListView.builder(
              controller: scrollController,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final limitedProducts = state.limitedItems;
                final item = limitedProducts[index];
                return BuildProducts(item: item);
              },
              itemCount: state.limitedItems.length,
            ),
          );
        } else if (state.getLimitedItemsStatus.isError) {
          return ShowErrorText();
        }
        return ShowLoader();
      },
    );
  }
}
