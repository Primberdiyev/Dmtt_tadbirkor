import 'package:objectbox/objectbox.dart';
import 'package:home/objectbox.g.dart';

@Entity()
class UserEntity {
  UserEntity({
    required this.firstName,
    required this.lastName,
    required this.dmtt,
    required this.district,
    required this.imageUrl,
    required this.userId,
    required this.phoneNumber,
    required this.hasShortGroup,
    required this.hasEmployeeAttendance,
    this.id = 0,
  });
  int id = 0;
  final int userId;
  final String firstName;
  final String lastName;
  final String dmtt;
  final String district;
  final String? imageUrl;
  final String phoneNumber;
  final bool hasShortGroup;
  final bool hasEmployeeAttendance;

  UserEntity copyWith({
    int? id,
    int? userId,
    String? firstName,
    String? lastName,
    String? dmtt,
    String? district,
    String? imageUrl,
    String? phoneNumber,
    bool? hasShortGroup,
    bool? hasEmployeeAttendance,
  }) {
    return UserEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      dmtt: dmtt ?? this.dmtt,
      district: district ?? this.district,
      imageUrl: imageUrl ?? this.imageUrl,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      hasShortGroup: hasShortGroup ?? this.hasShortGroup,
      hasEmployeeAttendance:
          hasEmployeeAttendance ?? this.hasEmployeeAttendance,
    );
  }
}
