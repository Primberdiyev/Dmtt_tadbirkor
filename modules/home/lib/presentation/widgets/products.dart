import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';

class Products extends StatelessWidget {
  const Products({
    super.key,
    required this.router,
  });
  final HomeRouter router;
  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final textStyles = theme.textStyles;

    return BlocBuilder<HomeBloc, HomeState>(
      buildWhen: (previous, current) =>
          previous.getCategoryStatus != current.getCategoryStatus,
      builder: (context, state) {
        final categories = state.categories;
        return state.getCategoryStatus.isSuccess
            ? GridView.builder(
              padding: EdgeInsets.zero,
              itemCount: categories.length,
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 8,
                mainAxisSpacing: 12,
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, index) {
                final item = categories[index];
                return GestureDetector(
                  onTap: () {
                    router.navigateToProductDetail(context, item);
                  },
                  child: Column(
                    children: [
                      BuildCachedImage(imageUrl: item.imageUrl),
                      Text(
                        item.name,
                        textAlign: TextAlign.center,
                        style: textStyles.body.bXLBody18,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        softWrap: true,
                      ),
                    ],
                  ),
                );
              },
            )
            : state.getCategoryStatus.isError
                ? ShowErrorText()
                : ShowLoader();
      },
    );
  }
}
