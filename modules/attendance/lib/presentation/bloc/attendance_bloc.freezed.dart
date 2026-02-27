// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceState {
  Statuses get attendanceStatus;
  Statuses get enterAttendanceStatus;
  Failure? get error;
  DateTime? get selectedDate;
  AttendanceEntity? get attendanceReport;
  int? get attendanceCount;
  Duration get remainingTime;

  /// Create a copy of AttendanceState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttendanceStateCopyWith<AttendanceState> get copyWith =>
      _$AttendanceStateCopyWithImpl<AttendanceState>(
          this as AttendanceState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttendanceState &&
            (identical(other.attendanceStatus, attendanceStatus) ||
                other.attendanceStatus == attendanceStatus) &&
            (identical(other.enterAttendanceStatus, enterAttendanceStatus) ||
                other.enterAttendanceStatus == enterAttendanceStatus) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.selectedDate, selectedDate) ||
                other.selectedDate == selectedDate) &&
            (identical(other.attendanceReport, attendanceReport) ||
                other.attendanceReport == attendanceReport) &&
            (identical(other.attendanceCount, attendanceCount) ||
                other.attendanceCount == attendanceCount) &&
            (identical(other.remainingTime, remainingTime) ||
                other.remainingTime == remainingTime));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      attendanceStatus,
      enterAttendanceStatus,
      error,
      selectedDate,
      attendanceReport,
      attendanceCount,
      remainingTime);

  @override
  String toString() {
    return 'AttendanceState(attendanceStatus: $attendanceStatus, enterAttendanceStatus: $enterAttendanceStatus, error: $error, selectedDate: $selectedDate, attendanceReport: $attendanceReport, attendanceCount: $attendanceCount, remainingTime: $remainingTime)';
  }
}

/// @nodoc
abstract mixin class $AttendanceStateCopyWith<$Res> {
  factory $AttendanceStateCopyWith(
          AttendanceState value, $Res Function(AttendanceState) _then) =
      _$AttendanceStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses attendanceStatus,
      Statuses enterAttendanceStatus,
      Failure? error,
      DateTime? selectedDate,
      AttendanceEntity? attendanceReport,
      int? attendanceCount,
      Duration remainingTime});
}

/// @nodoc
class _$AttendanceStateCopyWithImpl<$Res>
    implements $AttendanceStateCopyWith<$Res> {
  _$AttendanceStateCopyWithImpl(this._self, this._then);

  final AttendanceState _self;
  final $Res Function(AttendanceState) _then;

  /// Create a copy of AttendanceState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? attendanceStatus = null,
    Object? enterAttendanceStatus = null,
    Object? error = freezed,
    Object? selectedDate = freezed,
    Object? attendanceReport = freezed,
    Object? attendanceCount = freezed,
    Object? remainingTime = null,
  }) {
    return _then(_self.copyWith(
      attendanceStatus: null == attendanceStatus
          ? _self.attendanceStatus
          : attendanceStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      enterAttendanceStatus: null == enterAttendanceStatus
          ? _self.enterAttendanceStatus
          : enterAttendanceStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      selectedDate: freezed == selectedDate
          ? _self.selectedDate
          : selectedDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      attendanceReport: freezed == attendanceReport
          ? _self.attendanceReport
          : attendanceReport // ignore: cast_nullable_to_non_nullable
              as AttendanceEntity?,
      attendanceCount: freezed == attendanceCount
          ? _self.attendanceCount
          : attendanceCount // ignore: cast_nullable_to_non_nullable
              as int?,
      remainingTime: null == remainingTime
          ? _self.remainingTime
          : remainingTime // ignore: cast_nullable_to_non_nullable
              as Duration,
    ));
  }
}

/// @nodoc

class _AttendanceState extends AttendanceState {
  const _AttendanceState(
      {this.attendanceStatus = Statuses.initial,
      this.enterAttendanceStatus = Statuses.initial,
      this.error,
      this.selectedDate,
      this.attendanceReport,
      this.attendanceCount,
      this.remainingTime = Duration.zero})
      : super._();

  @override
  @JsonKey()
  final Statuses attendanceStatus;
  @override
  @JsonKey()
  final Statuses enterAttendanceStatus;
  @override
  final Failure? error;
  @override
  final DateTime? selectedDate;
  @override
  final AttendanceEntity? attendanceReport;
  @override
  final int? attendanceCount;
  @override
  @JsonKey()
  final Duration remainingTime;

  /// Create a copy of AttendanceState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AttendanceStateCopyWith<_AttendanceState> get copyWith =>
      __$AttendanceStateCopyWithImpl<_AttendanceState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AttendanceState &&
            (identical(other.attendanceStatus, attendanceStatus) ||
                other.attendanceStatus == attendanceStatus) &&
            (identical(other.enterAttendanceStatus, enterAttendanceStatus) ||
                other.enterAttendanceStatus == enterAttendanceStatus) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.selectedDate, selectedDate) ||
                other.selectedDate == selectedDate) &&
            (identical(other.attendanceReport, attendanceReport) ||
                other.attendanceReport == attendanceReport) &&
            (identical(other.attendanceCount, attendanceCount) ||
                other.attendanceCount == attendanceCount) &&
            (identical(other.remainingTime, remainingTime) ||
                other.remainingTime == remainingTime));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      attendanceStatus,
      enterAttendanceStatus,
      error,
      selectedDate,
      attendanceReport,
      attendanceCount,
      remainingTime);

  @override
  String toString() {
    return 'AttendanceState(attendanceStatus: $attendanceStatus, enterAttendanceStatus: $enterAttendanceStatus, error: $error, selectedDate: $selectedDate, attendanceReport: $attendanceReport, attendanceCount: $attendanceCount, remainingTime: $remainingTime)';
  }
}

/// @nodoc
abstract mixin class _$AttendanceStateCopyWith<$Res>
    implements $AttendanceStateCopyWith<$Res> {
  factory _$AttendanceStateCopyWith(
          _AttendanceState value, $Res Function(_AttendanceState) _then) =
      __$AttendanceStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses attendanceStatus,
      Statuses enterAttendanceStatus,
      Failure? error,
      DateTime? selectedDate,
      AttendanceEntity? attendanceReport,
      int? attendanceCount,
      Duration remainingTime});
}

/// @nodoc
class __$AttendanceStateCopyWithImpl<$Res>
    implements _$AttendanceStateCopyWith<$Res> {
  __$AttendanceStateCopyWithImpl(this._self, this._then);

  final _AttendanceState _self;
  final $Res Function(_AttendanceState) _then;

  /// Create a copy of AttendanceState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? attendanceStatus = null,
    Object? enterAttendanceStatus = null,
    Object? error = freezed,
    Object? selectedDate = freezed,
    Object? attendanceReport = freezed,
    Object? attendanceCount = freezed,
    Object? remainingTime = null,
  }) {
    return _then(_AttendanceState(
      attendanceStatus: null == attendanceStatus
          ? _self.attendanceStatus
          : attendanceStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      enterAttendanceStatus: null == enterAttendanceStatus
          ? _self.enterAttendanceStatus
          : enterAttendanceStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      selectedDate: freezed == selectedDate
          ? _self.selectedDate
          : selectedDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      attendanceReport: freezed == attendanceReport
          ? _self.attendanceReport
          : attendanceReport // ignore: cast_nullable_to_non_nullable
              as AttendanceEntity?,
      attendanceCount: freezed == attendanceCount
          ? _self.attendanceCount
          : attendanceCount // ignore: cast_nullable_to_non_nullable
              as int?,
      remainingTime: null == remainingTime
          ? _self.remainingTime
          : remainingTime // ignore: cast_nullable_to_non_nullable
              as Duration,
    ));
  }
}

// dart format on
