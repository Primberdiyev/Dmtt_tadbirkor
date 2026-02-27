import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

class WelcomeRouterImpl implements WelcomeRouter {
  @override
  void navigateToOnboarding(BuildContext context) => context.router.replace(
        OnboardingPageRoute(),
      );
}
