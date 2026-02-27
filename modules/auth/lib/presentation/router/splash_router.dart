import 'package:flutter/material.dart';

abstract interface class SplashRouter {
  void navigateToWelcome(BuildContext context);

  void navigateToLogin(BuildContext context);

  void navigateToHome(BuildContext context);
}
