import 'package:common_base/common_base.dart';

class AttendanceUseCaseParams extends Equatable {
  const AttendanceUseCaseParams({
    required this.morningChildCount,
    required this.shortGroupChildCount,
    required this.employeeCount,
  });
  final int? morningChildCount;
  final int? shortGroupChildCount;
  final int? employeeCount;

  @override
  List<Object?> get props => [
        morningChildCount,
        shortGroupChildCount,
        employeeCount,
      ];
}
