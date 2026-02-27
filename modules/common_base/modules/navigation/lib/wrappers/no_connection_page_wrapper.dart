import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

@RoutePage()
class NoConnectionPageWrapper extends StatelessWidget {
  const NoConnectionPageWrapper(
      {super.key, this.module = const CoreDiModule()});
  final CoreDiModule module;

  @override
  Widget build(BuildContext context) {
    return NoConnectionPage(
      module: module,
    );
  }
}
