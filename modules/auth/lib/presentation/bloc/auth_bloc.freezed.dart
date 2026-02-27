// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuthState {
  Statuses get loginStatus;
  Failure? get error;
  AuthStatuses? get authStatus;
  bool? get isInstalled;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AuthStateCopyWith<AuthState> get copyWith =>
      _$AuthStateCopyWithImpl<AuthState>(this as AuthState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AuthState &&
            (identical(other.loginStatus, loginStatus) ||
                other.loginStatus == loginStatus) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.authStatus, authStatus) ||
                other.authStatus == authStatus) &&
            (identical(other.isInstalled, isInstalled) ||
                other.isInstalled == isInstalled));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, loginStatus, error, authStatus, isInstalled);

  @override
  String toString() {
    return 'AuthState(loginStatus: $loginStatus, error: $error, authStatus: $authStatus, isInstalled: $isInstalled)';
  }
}

/// @nodoc
abstract mixin class $AuthStateCopyWith<$Res> {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) _then) =
      _$AuthStateCopyWithImpl;
  @useResult
  $Res call(
      {Statuses loginStatus,
      Failure? error,
      AuthStatuses? authStatus,
      bool? isInstalled});
}

/// @nodoc
class _$AuthStateCopyWithImpl<$Res> implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._self, this._then);

  final AuthState _self;
  final $Res Function(AuthState) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loginStatus = null,
    Object? error = freezed,
    Object? authStatus = freezed,
    Object? isInstalled = freezed,
  }) {
    return _then(_self.copyWith(
      loginStatus: null == loginStatus
          ? _self.loginStatus
          : loginStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      authStatus: freezed == authStatus
          ? _self.authStatus
          : authStatus // ignore: cast_nullable_to_non_nullable
              as AuthStatuses?,
      isInstalled: freezed == isInstalled
          ? _self.isInstalled
          : isInstalled // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc

class _AuthState extends AuthState {
  const _AuthState(
      {this.loginStatus = Statuses.initial,
      this.error,
      this.authStatus,
      this.isInstalled})
      : super._();

  @override
  @JsonKey()
  final Statuses loginStatus;
  @override
  final Failure? error;
  @override
  final AuthStatuses? authStatus;
  @override
  final bool? isInstalled;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AuthStateCopyWith<_AuthState> get copyWith =>
      __$AuthStateCopyWithImpl<_AuthState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AuthState &&
            (identical(other.loginStatus, loginStatus) ||
                other.loginStatus == loginStatus) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.authStatus, authStatus) ||
                other.authStatus == authStatus) &&
            (identical(other.isInstalled, isInstalled) ||
                other.isInstalled == isInstalled));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, loginStatus, error, authStatus, isInstalled);

  @override
  String toString() {
    return 'AuthState(loginStatus: $loginStatus, error: $error, authStatus: $authStatus, isInstalled: $isInstalled)';
  }
}

/// @nodoc
abstract mixin class _$AuthStateCopyWith<$Res>
    implements $AuthStateCopyWith<$Res> {
  factory _$AuthStateCopyWith(
          _AuthState value, $Res Function(_AuthState) _then) =
      __$AuthStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {Statuses loginStatus,
      Failure? error,
      AuthStatuses? authStatus,
      bool? isInstalled});
}

/// @nodoc
class __$AuthStateCopyWithImpl<$Res> implements _$AuthStateCopyWith<$Res> {
  __$AuthStateCopyWithImpl(this._self, this._then);

  final _AuthState _self;
  final $Res Function(_AuthState) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? loginStatus = null,
    Object? error = freezed,
    Object? authStatus = freezed,
    Object? isInstalled = freezed,
  }) {
    return _then(_AuthState(
      loginStatus: null == loginStatus
          ? _self.loginStatus
          : loginStatus // ignore: cast_nullable_to_non_nullable
              as Statuses,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as Failure?,
      authStatus: freezed == authStatus
          ? _self.authStatus
          : authStatus // ignore: cast_nullable_to_non_nullable
              as AuthStatuses?,
      isInstalled: freezed == isInstalled
          ? _self.isInstalled
          : isInstalled // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

// dart format on
