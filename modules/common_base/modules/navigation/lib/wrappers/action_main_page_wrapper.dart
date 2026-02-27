import 'package:action_main/action_main.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:home/home.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class ActionMainPageWrapper extends StatelessWidget {
  const ActionMainPageWrapper({
    this.module = const HomeDiModule(),
    super.key,
  });
  final HomeDiModule module;
  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<HomeBloc>(
        create: (context) => module.get<HomeBloc>(),
        builder: (_, bloc) {
          return ActionMainPage(
            router: ActionMainRouterImpl(),
          );
        },
      ),
    );
  }
}
