import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

@RoutePage()
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({
    super.key,
    required this.router,
  });
  final OnboardingRouter router;

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController pageController = PageController();
  final ValueNotifier<int> currentIndex = ValueNotifier(0);

  @override
  void dispose() {
    pageController.dispose();
    currentIndex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final colors = theme.colors;
    final textStyles = theme.textStyles;
    final uiElements = Assets.icons.uiElements;
    final locale = context.appLocale;
    final whiteTextColor = colors.textColors.whiteTextColor;
    final List<OnboardingModel> items = [
      OnboardingModel(
        title: locale.order,
        subtitle: locale.orderInfo,
        pathToImage: uiElements.order,
      ),
      OnboardingModel(
        title: locale.easyManage,
        subtitle: locale.easyManageInfo,
        pathToImage: uiElements.fastManage,
      ),
      OnboardingModel(
        title: locale.fastDelivery,
        subtitle: locale.fastDeliveryInfo,
        pathToImage: uiElements.fastDelivery,
      ),
    ];

    return SafeArea(
      child: Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Expanded(
              child: PageView(
                onPageChanged: (value) {
                  currentIndex.value = value;
                },
                controller: pageController,
                children: items
                    .map(
                      (e) => OnboardingItem(
                        title: e.title,
                        subtitle: e.subtitle,
                        pathToImage: e.pathToImage,
                      ),
                    )
                    .toList(),
              ),
            ),
            SizedBox(
              height: 36.h,
            ),
            SmoothPageIndicator(
              controller: pageController,
              count: 3,
              effect: CustomizableEffect(
                dotDecoration: DotDecoration(
                  width: 8.w,
                  height: 8.h,
                  color: colors.dotColors.notActiveDotColor,
                  borderRadius: BorderRadius.circular(4.r),
                ),
                activeDotDecoration: DotDecoration(
                  width: 32.w,
                  height: 8.h,
                  color: colors.dotColors.activeDotColor,
                  borderRadius: BorderRadius.circular(4),
                ),
                spacing: 6.0,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                top: 36.h,
                bottom: 48.h,
                right: 24.w,
                left: 24.w,
              ),
              child: DmttTextButton(
                onPressed: () {
                  if (currentIndex.value < items.length - 1) {
                    pageController.nextPage(
                      duration: Duration(
                        seconds: 1,
                      ),
                      curve: Curves.ease,
                    );
                  } else {
                    widget.router.navigateToAuth(context);
                  }
                },
                foregroundColor: whiteTextColor,
                text: Text(
                  currentIndex.value == 3 ? locale.letsGo : locale.next,
                  style: textStyles.body.bLBody16.copyWith(
                    color: whiteTextColor,
                  ),
                ),
                buttonColor: colors.button.bgPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
