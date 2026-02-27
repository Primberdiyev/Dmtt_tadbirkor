import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key, required this.router});
  final WelcomeRouter router;

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _welcomeSlideAnimation;
  late Animation<Offset> _descriptionSlideAnimation;
  late Animation<double> _welcomeFadeAnimation;
  late Animation<double> _descriptionFadeAnimation;

  @override
  void initState() {
    super.initState();
    initControllers();
    navigateToOnBoarding();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void initControllers() {
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _welcomeSlideAnimation = Tween<Offset>(
      begin: const Offset(0, -0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(
          0.0,
          0.5,
          curve: Curves.easeOutCubic,
        ),
      ),
    );

    _descriptionSlideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(
          0.5,
          1.0,
          curve: Curves.easeOutCubic,
        ),
      ),
    );

    _welcomeFadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(
          0.0,
          0.5,
          curve: Curves.easeIn,
        ),
      ),
    );

    _descriptionFadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(
          0.5,
          1.0,
          curve: Curves.easeIn,
        ),
      ),
    );

    _animationController.forward();
  }

  Future<void> navigateToOnBoarding() async {
    await Future.delayed(Duration(seconds: 4));
    if (mounted) {
      widget.router.navigateToOnboarding(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.themes;
    final textStyles = theme.textStyles;
    final locale = context.appLocale;
    final colors = theme.colors;

    return SafeArea(
      child: Scaffold(
        extendBody: true,
        body: Stack(
          children: [
            Positioned.fill(
              child: Assets.icons.uiElements.welcome.image(
                fit: BoxFit.cover,
              ),
            ),
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0.4, 1.0],
                    colors: [
                      colors.splashGradientColors.splashGradientTop,
                      colors.splashGradientColors.splashGradientBottom,
                    ],
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SlideTransition(
                    position: _welcomeSlideAnimation,
                    child: FadeTransition(
                      opacity: _welcomeFadeAnimation,
                      child: Text(
                        textAlign: TextAlign.center,
                        locale.welcome,
                        style: textStyles.heading.head1.copyWith(
                          color: colors
                              .onboardingTitleColors.onboardingTitleRightColor,
                        ),
                      ),
                    ),
                  ),
                  SlideTransition(
                    position: _descriptionSlideAnimation,
                    child: FadeTransition(
                      opacity: _descriptionFadeAnimation,
                      child: Padding(
                        padding: const EdgeInsets.only(
                          right: 24,
                          left: 24,
                          bottom: 48,
                          top: 20,
                        ),
                        child: Text(
                          locale.aboutDMTT,
                          textAlign: TextAlign.center,
                          style: textStyles.body.mXLBody18.copyWith(
                            color: colors.textColors.whiteTextColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
