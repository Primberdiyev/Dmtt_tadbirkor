import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

class SplashRouterImpl implements SplashRouter {
  @override
  void navigateToWelcome(BuildContext context) => context.router.replace(
        WelcomePageRoute(),
      );

  @override
  void navigateToHome(BuildContext context) =>
      context.router.replace(ActionMainPageRoute());

  @override
  void navigateToLogin(BuildContext context) =>
      context.router.replace(LoginPageRoute());
}
