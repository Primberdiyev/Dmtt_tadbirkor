import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CustomTopBar extends StatefulWidget implements PreferredSizeWidget {
  const CustomTopBar({
    super.key,
    this.arwBack,
    this.appLogo,
    this.title,
    this.actions,
    this.tabNames,
    required this.isTabWithIndicator,
    this.pageController,
  });

  final bool isTabWithIndicator;
  final Widget? arwBack;
  final Widget? appLogo;
  final String? title;
  final List<Widget>? actions;
  final List<String>? tabNames;
  final PageController? pageController;
  @override
  State<CustomTopBar> createState() => _CustomTopBarState();

  @override
  Size get preferredSize => Size.fromHeight(
        isTabWithIndicator ? 105 : 48,
      );
}

class _CustomTopBarState extends State<CustomTopBar> {
  late final VoidCallback _pageListener;

  final ValueNotifier<double> _currentPage = ValueNotifier(0);
  @override
  void initState() {
    super.initState();
    _pageListener = () {
      if (widget.pageController?.hasClients ?? false) {
        _currentPage.value = widget.pageController?.page?.toDouble() ?? 0;
      }
    };
    widget.pageController?.addListener(_pageListener);
  }

  @override
  void dispose() {
    widget.pageController?.removeListener(_pageListener);
    _currentPage.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 24,
      ),
      child: AppBar(
        forceMaterialTransparency: true,
        bottom: widget.isTabWithIndicator
            ? PreferredSize(
                preferredSize: Size.fromHeight(50),
                child: ValueListenableBuilder(
                  valueListenable: _currentPage,
                  builder: (
                    BuildContext context,
                    double value,
                    Widget? child,
                  ) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        widget.tabNames?.length ?? 0,
                        (index) {
                          final round = value.round();
                          return Expanded(
                            child: Column(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    widget.pageController?.jumpToPage(index);
                                  },
                                  child: Text(
                                    widget.tabNames?[index] ?? '',
                                    style: TextStyle(
                                      color: index == round
                                          ? Colors.green
                                          : Colors.grey,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 12,
                                ),
                                SizedBox(
                                  height: 4,
                                  child: Align(
                                    alignment: Alignment.center,
                                    child: AnimatedContainer(
                                      duration: Duration(milliseconds: 300),
                                      height: index == round ? 4 : 2,
                                      decoration: BoxDecoration(
                                        color: index == round
                                            ? Colors.green
                                            : Color(
                                                0xffEEEEEE,
                                              ),
                                        borderRadius: BorderRadius.circular(3),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              )
            : null,
        leadingWidth:
            widget.arwBack != null && widget.appLogo != null ? 64 : 24,
        leading: Row(
          children: [
            widget.appLogo ?? SizedBox(),
            GestureDetector(
              onTap: () {
                context.router.pop();
              },
              child: widget.arwBack ?? SizedBox(),
            ),
          ],
        ),
        title: Text(
          widget.title ?? '',
          style: context.themes.textStyles.heading.head4,
        ),
        actions: widget.actions ?? [],
      ),
    );
  }
}
