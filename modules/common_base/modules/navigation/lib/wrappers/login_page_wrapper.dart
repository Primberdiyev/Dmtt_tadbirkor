import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:auth/auth.dart';

@RoutePage()
class LoginPageWrapper extends StatelessWidget {
  const LoginPageWrapper({
    this.module = const AccountDiModule(),
    super.key,
  });

  final AccountDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<AuthBloc>(
        create: (_) => module.get<AuthBloc>(),
        builder: (_, bloc) {
          return LoginPage(
            router: LoginRouterImpl(),
          );
        },
      ),
    );
  }
}
