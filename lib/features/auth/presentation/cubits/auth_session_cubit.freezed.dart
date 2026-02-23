// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_session_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AuthSessionState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(AuthTokensEntity tokens) authenticated,
    required TResult Function() unauthenticated,
    required TResult Function() refreshing,
    required TResult Function(Failure failure) failure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(AuthTokensEntity tokens)? authenticated,
    TResult? Function()? unauthenticated,
    TResult? Function()? refreshing,
    TResult? Function(Failure failure)? failure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(AuthTokensEntity tokens)? authenticated,
    TResult Function()? unauthenticated,
    TResult Function()? refreshing,
    TResult Function(Failure failure)? failure,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthSessionInitial value) initial,
    required TResult Function(AuthSessionAuthenticated value) authenticated,
    required TResult Function(AuthSessionUnauthenticated value) unauthenticated,
    required TResult Function(AuthSessionRefreshing value) refreshing,
    required TResult Function(AuthSessionFailure value) failure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthSessionInitial value)? initial,
    TResult? Function(AuthSessionAuthenticated value)? authenticated,
    TResult? Function(AuthSessionUnauthenticated value)? unauthenticated,
    TResult? Function(AuthSessionRefreshing value)? refreshing,
    TResult? Function(AuthSessionFailure value)? failure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthSessionInitial value)? initial,
    TResult Function(AuthSessionAuthenticated value)? authenticated,
    TResult Function(AuthSessionUnauthenticated value)? unauthenticated,
    TResult Function(AuthSessionRefreshing value)? refreshing,
    TResult Function(AuthSessionFailure value)? failure,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthSessionStateCopyWith<$Res> {
  factory $AuthSessionStateCopyWith(
          AuthSessionState value, $Res Function(AuthSessionState) then) =
      _$AuthSessionStateCopyWithImpl<$Res, AuthSessionState>;
}

/// @nodoc
class _$AuthSessionStateCopyWithImpl<$Res, $Val extends AuthSessionState>
    implements $AuthSessionStateCopyWith<$Res> {
  _$AuthSessionStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$AuthSessionInitialImplCopyWith<$Res> {
  factory _$$AuthSessionInitialImplCopyWith(_$AuthSessionInitialImpl value,
          $Res Function(_$AuthSessionInitialImpl) then) =
      __$$AuthSessionInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AuthSessionInitialImplCopyWithImpl<$Res>
    extends _$AuthSessionStateCopyWithImpl<$Res, _$AuthSessionInitialImpl>
    implements _$$AuthSessionInitialImplCopyWith<$Res> {
  __$$AuthSessionInitialImplCopyWithImpl(_$AuthSessionInitialImpl _value,
      $Res Function(_$AuthSessionInitialImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$AuthSessionInitialImpl implements AuthSessionInitial {
  const _$AuthSessionInitialImpl();

  @override
  String toString() {
    return 'AuthSessionState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$AuthSessionInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(AuthTokensEntity tokens) authenticated,
    required TResult Function() unauthenticated,
    required TResult Function() refreshing,
    required TResult Function(Failure failure) failure,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(AuthTokensEntity tokens)? authenticated,
    TResult? Function()? unauthenticated,
    TResult? Function()? refreshing,
    TResult? Function(Failure failure)? failure,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(AuthTokensEntity tokens)? authenticated,
    TResult Function()? unauthenticated,
    TResult Function()? refreshing,
    TResult Function(Failure failure)? failure,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthSessionInitial value) initial,
    required TResult Function(AuthSessionAuthenticated value) authenticated,
    required TResult Function(AuthSessionUnauthenticated value) unauthenticated,
    required TResult Function(AuthSessionRefreshing value) refreshing,
    required TResult Function(AuthSessionFailure value) failure,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthSessionInitial value)? initial,
    TResult? Function(AuthSessionAuthenticated value)? authenticated,
    TResult? Function(AuthSessionUnauthenticated value)? unauthenticated,
    TResult? Function(AuthSessionRefreshing value)? refreshing,
    TResult? Function(AuthSessionFailure value)? failure,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthSessionInitial value)? initial,
    TResult Function(AuthSessionAuthenticated value)? authenticated,
    TResult Function(AuthSessionUnauthenticated value)? unauthenticated,
    TResult Function(AuthSessionRefreshing value)? refreshing,
    TResult Function(AuthSessionFailure value)? failure,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class AuthSessionInitial implements AuthSessionState {
  const factory AuthSessionInitial() = _$AuthSessionInitialImpl;
}

/// @nodoc
abstract class _$$AuthSessionAuthenticatedImplCopyWith<$Res> {
  factory _$$AuthSessionAuthenticatedImplCopyWith(
          _$AuthSessionAuthenticatedImpl value,
          $Res Function(_$AuthSessionAuthenticatedImpl) then) =
      __$$AuthSessionAuthenticatedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({AuthTokensEntity tokens});
}

/// @nodoc
class __$$AuthSessionAuthenticatedImplCopyWithImpl<$Res>
    extends _$AuthSessionStateCopyWithImpl<$Res, _$AuthSessionAuthenticatedImpl>
    implements _$$AuthSessionAuthenticatedImplCopyWith<$Res> {
  __$$AuthSessionAuthenticatedImplCopyWithImpl(
      _$AuthSessionAuthenticatedImpl _value,
      $Res Function(_$AuthSessionAuthenticatedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tokens = null,
  }) {
    return _then(_$AuthSessionAuthenticatedImpl(
      tokens: null == tokens
          ? _value.tokens
          : tokens // ignore: cast_nullable_to_non_nullable
              as AuthTokensEntity,
    ));
  }
}

/// @nodoc

class _$AuthSessionAuthenticatedImpl implements AuthSessionAuthenticated {
  const _$AuthSessionAuthenticatedImpl({required this.tokens});

  @override
  final AuthTokensEntity tokens;

  @override
  String toString() {
    return 'AuthSessionState.authenticated(tokens: $tokens)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthSessionAuthenticatedImpl &&
            (identical(other.tokens, tokens) || other.tokens == tokens));
  }

  @override
  int get hashCode => Object.hash(runtimeType, tokens);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthSessionAuthenticatedImplCopyWith<_$AuthSessionAuthenticatedImpl>
      get copyWith => __$$AuthSessionAuthenticatedImplCopyWithImpl<
          _$AuthSessionAuthenticatedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(AuthTokensEntity tokens) authenticated,
    required TResult Function() unauthenticated,
    required TResult Function() refreshing,
    required TResult Function(Failure failure) failure,
  }) {
    return authenticated(tokens);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(AuthTokensEntity tokens)? authenticated,
    TResult? Function()? unauthenticated,
    TResult? Function()? refreshing,
    TResult? Function(Failure failure)? failure,
  }) {
    return authenticated?.call(tokens);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(AuthTokensEntity tokens)? authenticated,
    TResult Function()? unauthenticated,
    TResult Function()? refreshing,
    TResult Function(Failure failure)? failure,
    required TResult orElse(),
  }) {
    if (authenticated != null) {
      return authenticated(tokens);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthSessionInitial value) initial,
    required TResult Function(AuthSessionAuthenticated value) authenticated,
    required TResult Function(AuthSessionUnauthenticated value) unauthenticated,
    required TResult Function(AuthSessionRefreshing value) refreshing,
    required TResult Function(AuthSessionFailure value) failure,
  }) {
    return authenticated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthSessionInitial value)? initial,
    TResult? Function(AuthSessionAuthenticated value)? authenticated,
    TResult? Function(AuthSessionUnauthenticated value)? unauthenticated,
    TResult? Function(AuthSessionRefreshing value)? refreshing,
    TResult? Function(AuthSessionFailure value)? failure,
  }) {
    return authenticated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthSessionInitial value)? initial,
    TResult Function(AuthSessionAuthenticated value)? authenticated,
    TResult Function(AuthSessionUnauthenticated value)? unauthenticated,
    TResult Function(AuthSessionRefreshing value)? refreshing,
    TResult Function(AuthSessionFailure value)? failure,
    required TResult orElse(),
  }) {
    if (authenticated != null) {
      return authenticated(this);
    }
    return orElse();
  }
}

abstract class AuthSessionAuthenticated implements AuthSessionState {
  const factory AuthSessionAuthenticated(
          {required final AuthTokensEntity tokens}) =
      _$AuthSessionAuthenticatedImpl;

  AuthTokensEntity get tokens;
  @JsonKey(ignore: true)
  _$$AuthSessionAuthenticatedImplCopyWith<_$AuthSessionAuthenticatedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AuthSessionUnauthenticatedImplCopyWith<$Res> {
  factory _$$AuthSessionUnauthenticatedImplCopyWith(
          _$AuthSessionUnauthenticatedImpl value,
          $Res Function(_$AuthSessionUnauthenticatedImpl) then) =
      __$$AuthSessionUnauthenticatedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AuthSessionUnauthenticatedImplCopyWithImpl<$Res>
    extends _$AuthSessionStateCopyWithImpl<$Res,
        _$AuthSessionUnauthenticatedImpl>
    implements _$$AuthSessionUnauthenticatedImplCopyWith<$Res> {
  __$$AuthSessionUnauthenticatedImplCopyWithImpl(
      _$AuthSessionUnauthenticatedImpl _value,
      $Res Function(_$AuthSessionUnauthenticatedImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$AuthSessionUnauthenticatedImpl implements AuthSessionUnauthenticated {
  const _$AuthSessionUnauthenticatedImpl();

  @override
  String toString() {
    return 'AuthSessionState.unauthenticated()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthSessionUnauthenticatedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(AuthTokensEntity tokens) authenticated,
    required TResult Function() unauthenticated,
    required TResult Function() refreshing,
    required TResult Function(Failure failure) failure,
  }) {
    return unauthenticated();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(AuthTokensEntity tokens)? authenticated,
    TResult? Function()? unauthenticated,
    TResult? Function()? refreshing,
    TResult? Function(Failure failure)? failure,
  }) {
    return unauthenticated?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(AuthTokensEntity tokens)? authenticated,
    TResult Function()? unauthenticated,
    TResult Function()? refreshing,
    TResult Function(Failure failure)? failure,
    required TResult orElse(),
  }) {
    if (unauthenticated != null) {
      return unauthenticated();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthSessionInitial value) initial,
    required TResult Function(AuthSessionAuthenticated value) authenticated,
    required TResult Function(AuthSessionUnauthenticated value) unauthenticated,
    required TResult Function(AuthSessionRefreshing value) refreshing,
    required TResult Function(AuthSessionFailure value) failure,
  }) {
    return unauthenticated(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthSessionInitial value)? initial,
    TResult? Function(AuthSessionAuthenticated value)? authenticated,
    TResult? Function(AuthSessionUnauthenticated value)? unauthenticated,
    TResult? Function(AuthSessionRefreshing value)? refreshing,
    TResult? Function(AuthSessionFailure value)? failure,
  }) {
    return unauthenticated?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthSessionInitial value)? initial,
    TResult Function(AuthSessionAuthenticated value)? authenticated,
    TResult Function(AuthSessionUnauthenticated value)? unauthenticated,
    TResult Function(AuthSessionRefreshing value)? refreshing,
    TResult Function(AuthSessionFailure value)? failure,
    required TResult orElse(),
  }) {
    if (unauthenticated != null) {
      return unauthenticated(this);
    }
    return orElse();
  }
}

abstract class AuthSessionUnauthenticated implements AuthSessionState {
  const factory AuthSessionUnauthenticated() = _$AuthSessionUnauthenticatedImpl;
}

/// @nodoc
abstract class _$$AuthSessionRefreshingImplCopyWith<$Res> {
  factory _$$AuthSessionRefreshingImplCopyWith(
          _$AuthSessionRefreshingImpl value,
          $Res Function(_$AuthSessionRefreshingImpl) then) =
      __$$AuthSessionRefreshingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AuthSessionRefreshingImplCopyWithImpl<$Res>
    extends _$AuthSessionStateCopyWithImpl<$Res, _$AuthSessionRefreshingImpl>
    implements _$$AuthSessionRefreshingImplCopyWith<$Res> {
  __$$AuthSessionRefreshingImplCopyWithImpl(_$AuthSessionRefreshingImpl _value,
      $Res Function(_$AuthSessionRefreshingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$AuthSessionRefreshingImpl implements AuthSessionRefreshing {
  const _$AuthSessionRefreshingImpl();

  @override
  String toString() {
    return 'AuthSessionState.refreshing()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthSessionRefreshingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(AuthTokensEntity tokens) authenticated,
    required TResult Function() unauthenticated,
    required TResult Function() refreshing,
    required TResult Function(Failure failure) failure,
  }) {
    return refreshing();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(AuthTokensEntity tokens)? authenticated,
    TResult? Function()? unauthenticated,
    TResult? Function()? refreshing,
    TResult? Function(Failure failure)? failure,
  }) {
    return refreshing?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(AuthTokensEntity tokens)? authenticated,
    TResult Function()? unauthenticated,
    TResult Function()? refreshing,
    TResult Function(Failure failure)? failure,
    required TResult orElse(),
  }) {
    if (refreshing != null) {
      return refreshing();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthSessionInitial value) initial,
    required TResult Function(AuthSessionAuthenticated value) authenticated,
    required TResult Function(AuthSessionUnauthenticated value) unauthenticated,
    required TResult Function(AuthSessionRefreshing value) refreshing,
    required TResult Function(AuthSessionFailure value) failure,
  }) {
    return refreshing(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthSessionInitial value)? initial,
    TResult? Function(AuthSessionAuthenticated value)? authenticated,
    TResult? Function(AuthSessionUnauthenticated value)? unauthenticated,
    TResult? Function(AuthSessionRefreshing value)? refreshing,
    TResult? Function(AuthSessionFailure value)? failure,
  }) {
    return refreshing?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthSessionInitial value)? initial,
    TResult Function(AuthSessionAuthenticated value)? authenticated,
    TResult Function(AuthSessionUnauthenticated value)? unauthenticated,
    TResult Function(AuthSessionRefreshing value)? refreshing,
    TResult Function(AuthSessionFailure value)? failure,
    required TResult orElse(),
  }) {
    if (refreshing != null) {
      return refreshing(this);
    }
    return orElse();
  }
}

abstract class AuthSessionRefreshing implements AuthSessionState {
  const factory AuthSessionRefreshing() = _$AuthSessionRefreshingImpl;
}

/// @nodoc
abstract class _$$AuthSessionFailureImplCopyWith<$Res> {
  factory _$$AuthSessionFailureImplCopyWith(_$AuthSessionFailureImpl value,
          $Res Function(_$AuthSessionFailureImpl) then) =
      __$$AuthSessionFailureImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Failure failure});

  $FailureCopyWith<$Res> get failure;
}

/// @nodoc
class __$$AuthSessionFailureImplCopyWithImpl<$Res>
    extends _$AuthSessionStateCopyWithImpl<$Res, _$AuthSessionFailureImpl>
    implements _$$AuthSessionFailureImplCopyWith<$Res> {
  __$$AuthSessionFailureImplCopyWithImpl(_$AuthSessionFailureImpl _value,
      $Res Function(_$AuthSessionFailureImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? failure = null,
  }) {
    return _then(_$AuthSessionFailureImpl(
      failure: null == failure
          ? _value.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as Failure,
    ));
  }

  @override
  @pragma('vm:prefer-inline')
  $FailureCopyWith<$Res> get failure {
    return $FailureCopyWith<$Res>(_value.failure, (value) {
      return _then(_value.copyWith(failure: value));
    });
  }
}

/// @nodoc

class _$AuthSessionFailureImpl implements AuthSessionFailure {
  const _$AuthSessionFailureImpl({required this.failure});

  @override
  final Failure failure;

  @override
  String toString() {
    return 'AuthSessionState.failure(failure: $failure)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthSessionFailureImpl &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode => Object.hash(runtimeType, failure);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthSessionFailureImplCopyWith<_$AuthSessionFailureImpl> get copyWith =>
      __$$AuthSessionFailureImplCopyWithImpl<_$AuthSessionFailureImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(AuthTokensEntity tokens) authenticated,
    required TResult Function() unauthenticated,
    required TResult Function() refreshing,
    required TResult Function(Failure failure) failure,
  }) {
    return failure(this.failure);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(AuthTokensEntity tokens)? authenticated,
    TResult? Function()? unauthenticated,
    TResult? Function()? refreshing,
    TResult? Function(Failure failure)? failure,
  }) {
    return failure?.call(this.failure);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(AuthTokensEntity tokens)? authenticated,
    TResult Function()? unauthenticated,
    TResult Function()? refreshing,
    TResult Function(Failure failure)? failure,
    required TResult orElse(),
  }) {
    if (failure != null) {
      return failure(this.failure);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AuthSessionInitial value) initial,
    required TResult Function(AuthSessionAuthenticated value) authenticated,
    required TResult Function(AuthSessionUnauthenticated value) unauthenticated,
    required TResult Function(AuthSessionRefreshing value) refreshing,
    required TResult Function(AuthSessionFailure value) failure,
  }) {
    return failure(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AuthSessionInitial value)? initial,
    TResult? Function(AuthSessionAuthenticated value)? authenticated,
    TResult? Function(AuthSessionUnauthenticated value)? unauthenticated,
    TResult? Function(AuthSessionRefreshing value)? refreshing,
    TResult? Function(AuthSessionFailure value)? failure,
  }) {
    return failure?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AuthSessionInitial value)? initial,
    TResult Function(AuthSessionAuthenticated value)? authenticated,
    TResult Function(AuthSessionUnauthenticated value)? unauthenticated,
    TResult Function(AuthSessionRefreshing value)? refreshing,
    TResult Function(AuthSessionFailure value)? failure,
    required TResult orElse(),
  }) {
    if (failure != null) {
      return failure(this);
    }
    return orElse();
  }
}

abstract class AuthSessionFailure implements AuthSessionState {
  const factory AuthSessionFailure({required final Failure failure}) =
      _$AuthSessionFailureImpl;

  Failure get failure;
  @JsonKey(ignore: true)
  _$$AuthSessionFailureImplCopyWith<_$AuthSessionFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
