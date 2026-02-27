import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

class LoginInTypeRouterImpl implements LoginInTypeRouter {
  @override
  void navigateToLogin(BuildContext context) => context.router.push(
        LoginPageRoute(),
      );
}
