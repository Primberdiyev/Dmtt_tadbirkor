import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

class OnboardingRouterImpl implements OnboardingRouter {
  @override
  void navigateToAuth(BuildContext context) =>
      context.replaceRoute(LoginPageRoute());
}
