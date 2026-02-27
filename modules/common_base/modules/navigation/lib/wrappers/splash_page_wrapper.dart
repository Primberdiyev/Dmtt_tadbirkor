import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

@RoutePage()
class SplashPageWrapper extends StatelessWidget {
  const SplashPageWrapper({
    super.key,
    this.module = const AccountDiModule(),
  });

  final AccountDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer(
        create: (context) => module.get<AuthBloc>(),
        builder: (_, bloc) {
          return SplashPage(
            router: SplashRouterImpl(),
          );
        },
      ),
    );
  }
}
