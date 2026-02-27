// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileState {
  Failure? get error;
  Statuses get getUserDataStatus;
  Statuses get updateUserDataStatus;
  UserEntity? get user;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ProfileStateCopyWith<ProfileState> get copyWith =>
      _$ProfileStateCopyWithImpl<ProfileState>(
          this as ProfileState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ProfileState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.getUserDataStatus, getUserDataStatus) ||
                other.getUserDataStatus == getUserDataStatus) &&
            (identical(other.updateUserDataStatus, updateUserDataStatus) ||
                other.updateUserDataStatus == updateUserDataStatus) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, error, getUserDataStatus, updateUserDataStatus, user);

  @override
  String toString() {
    return 'ProfileState(error: $error, getUserDataStatus: $getUserDataStatus, updateUserDataStatus: $updateUserDataStatus, user: $user)';
  }
}

/// @nodoc
abstract mixin class $ProfileStateCopyWith<$Res> {
  factory $ProfileStateCopyWith(
          ProfileState value, $Res Function(ProfileState) _then) =
      _$ProfileStateCopyWithImpl;
  @useResult
  $Res call(
      {Failure? error,
      Statuses getUserDataStatus,
      Statuses updateUserDataStatus,
      UserEntity? user});
}

/// @nodoc
class _$ProfileStateCopyWithImpl<$Res> implements $ProfileStateCopyWith<$Res> {
  _$ProfileStateCopyWithImpl(this._self, this._then);

  final ProfileState _self;
  final $Res Function(ProfileState) _then;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? getUserDataStatus = null,
    Object? updateUserDataStatus = null,
    Object? user = freezed,
  }) {
    return _then(_self.copyWith(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      getUserDataStatus: null == getUserDataStatus
          ? _self.getUserDataStatus
          : getUserDataStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      updateUserDataStatus: null == updateUserDataStatus
          ? _self.updateUserDataStatus
          : updateUserDataStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      user: freezed == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserEntity?,
    ));
  }
}

/// @nodoc

class _ProfileState extends ProfileState {
  const _ProfileState(
      {this.error,
      this.getUserDataStatus = Statuses.initial,
      this.updateUserDataStatus = Statuses.initial,
      this.user})
      : super._();

  @override
  final Failure? error;
  @override
  @JsonKey()
  final Statuses getUserDataStatus;
  @override
  @JsonKey()
  final Statuses updateUserDataStatus;
  @override
  final UserEntity? user;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ProfileStateCopyWith<_ProfileState> get copyWith =>
      __$ProfileStateCopyWithImpl<_ProfileState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ProfileState &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.getUserDataStatus, getUserDataStatus) ||
                other.getUserDataStatus == getUserDataStatus) &&
            (identical(other.updateUserDataStatus, updateUserDataStatus) ||
                other.updateUserDataStatus == updateUserDataStatus) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, error, getUserDataStatus, updateUserDataStatus, user);

  @override
  String toString() {
    return 'ProfileState(error: $error, getUserDataStatus: $getUserDataStatus, updateUserDataStatus: $updateUserDataStatus, user: $user)';
  }
}

/// @nodoc
abstract mixin class _$ProfileStateCopyWith<$Res>
    implements $ProfileStateCopyWith<$Res> {
  factory _$ProfileStateCopyWith(
          _ProfileState value, $Res Function(_ProfileState) _then) =
      __$ProfileStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Failure? error,
      Statuses getUserDataStatus,
      Statuses updateUserDataStatus,
      UserEntity? user});
}

/// @nodoc
class __$ProfileStateCopyWithImpl<$Res>
    implements _$ProfileStateCopyWith<$Res> {
  __$ProfileStateCopyWithImpl(this._self, this._then);

  final _ProfileState _self;
  final $Res Function(_ProfileState) _then;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = freezed,
    Object? getUserDataStatus = null,
    Object? updateUserDataStatus = null,
    Object? user = freezed,
  }) {
    return _then(_ProfileState(
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      getUserDataStatus: null == getUserDataStatus
          ? _self.getUserDataStatus
          : getUserDataStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      updateUserDataStatus: null == updateUserDataStatus
          ? _self.updateUserDataStatus
          : updateUserDataStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      user: freezed == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserEntity?,
    ));
  }
}

// dart format on
