import 'package:attendance/attendance.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

@RoutePage()
class AttendancePageWrapper extends StatelessWidget {
  const AttendancePageWrapper({
    super.key,
    this.module = const AttendanceDiModule(),
  });
  final AttendanceDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<AttendanceBloc>(
        create: (context) => module.get<AttendanceBloc>(),
        builder: (_, bloc) {
          return AttendancePage();
        },
      ),
    );
  }
}
