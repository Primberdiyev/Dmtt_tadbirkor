import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class LoginTypePageWrapper extends StatelessWidget {
  const LoginTypePageWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return LogInTypePage(
      router: LoginInTypeRouterImpl(),
    );
  }
}
