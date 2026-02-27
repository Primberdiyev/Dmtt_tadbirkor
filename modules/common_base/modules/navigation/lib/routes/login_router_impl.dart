import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

class LoginRouterImpl implements LoginRouter {
  @override
  void navigateToHome(BuildContext context) => context.router.replaceAll(
        [
          ActionMainPageRoute(),
        ],
      );
}
