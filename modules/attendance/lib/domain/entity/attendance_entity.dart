class AttendanceEntity {
  AttendanceEntity({
    required this.id,
    required this.date,
    required this.name,
    required this.region,
    required this.district,
    required this.morningChildCount,
    required this.shortGroupChildCount,
    required this.employeeCount,
  });
  factory AttendanceEntity.initial({
    int? morningChildCount,
    int? shortGroupChildCount,
    int? employeeCount,
  }) {
    return AttendanceEntity(
      shortGroupChildCount: shortGroupChildCount ?? 0,
      date: DateTime.now(),
      district: 0,
      id: 0,
      morningChildCount: morningChildCount ?? 0,
      name: '',
      region: 0,
      employeeCount: employeeCount ?? 0,
    );
  }

  final int id;
  final DateTime date;
  final String name;
  final int region;
  final int district;
  final int morningChildCount;
  final int shortGroupChildCount;
  final int employeeCount;
}
