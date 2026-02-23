// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$LoginState {
  String get customerId => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;
  bool get showErrorMessages => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String customerId, String password, bool showErrorMessages)
        initial,
    required TResult Function(
            String customerId, String password, bool showErrorMessages)
        inputChanged,
    required TResult Function(
            String customerId, String password, bool showErrorMessages)
        loading,
    required TResult Function(String customerId, String password,
            String twoFactorToken, String twoFactorCode, bool showErrorMessages)
        requires2FA,
    required TResult Function(String customerId, String password,
            String twoFactorToken, String twoFactorCode, bool showErrorMessages)
        verifying2FA,
    required TResult Function(Either<Failure, LoginEntity> result,
            String customerId, String password, bool showErrorMessages)
        result,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String customerId, String password, bool showErrorMessages)?
        initial,
    TResult? Function(
            String customerId, String password, bool showErrorMessages)?
        inputChanged,
    TResult? Function(
            String customerId, String password, bool showErrorMessages)?
        loading,
    TResult? Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        requires2FA,
    TResult? Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        verifying2FA,
    TResult? Function(Either<Failure, LoginEntity> result, String customerId,
            String password, bool showErrorMessages)?
        result,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String customerId, String password, bool showErrorMessages)?
        initial,
    TResult Function(
            String customerId, String password, bool showErrorMessages)?
        inputChanged,
    TResult Function(
            String customerId, String password, bool showErrorMessages)?
        loading,
    TResult Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        requires2FA,
    TResult Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        verifying2FA,
    TResult Function(Either<Failure, LoginEntity> result, String customerId,
            String password, bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoginInitial value) initial,
    required TResult Function(LoginInputChanged value) inputChanged,
    required TResult Function(LoginLoading value) loading,
    required TResult Function(LoginRequires2FA value) requires2FA,
    required TResult Function(LoginVerifying2FA value) verifying2FA,
    required TResult Function(LoginResult value) result,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoginInitial value)? initial,
    TResult? Function(LoginInputChanged value)? inputChanged,
    TResult? Function(LoginLoading value)? loading,
    TResult? Function(LoginRequires2FA value)? requires2FA,
    TResult? Function(LoginVerifying2FA value)? verifying2FA,
    TResult? Function(LoginResult value)? result,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoginInitial value)? initial,
    TResult Function(LoginInputChanged value)? inputChanged,
    TResult Function(LoginLoading value)? loading,
    TResult Function(LoginRequires2FA value)? requires2FA,
    TResult Function(LoginVerifying2FA value)? verifying2FA,
    TResult Function(LoginResult value)? result,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $LoginStateCopyWith<LoginState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginStateCopyWith<$Res> {
  factory $LoginStateCopyWith(
          LoginState value, $Res Function(LoginState) then) =
      _$LoginStateCopyWithImpl<$Res, LoginState>;
  @useResult
  $Res call({String customerId, String password, bool showErrorMessages});
}

/// @nodoc
class _$LoginStateCopyWithImpl<$Res, $Val extends LoginState>
    implements $LoginStateCopyWith<$Res> {
  _$LoginStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? customerId = null,
    Object? password = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_value.copyWith(
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoginInitialImplCopyWith<$Res>
    implements $LoginStateCopyWith<$Res> {
  factory _$$LoginInitialImplCopyWith(
          _$LoginInitialImpl value, $Res Function(_$LoginInitialImpl) then) =
      __$$LoginInitialImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String customerId, String password, bool showErrorMessages});
}

/// @nodoc
class __$$LoginInitialImplCopyWithImpl<$Res>
    extends _$LoginStateCopyWithImpl<$Res, _$LoginInitialImpl>
    implements _$$LoginInitialImplCopyWith<$Res> {
  __$$LoginInitialImplCopyWithImpl(
      _$LoginInitialImpl _value, $Res Function(_$LoginInitialImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? customerId = null,
    Object? password = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_$LoginInitialImpl(
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$LoginInitialImpl implements LoginInitial {
  const _$LoginInitialImpl(
      {this.customerId = '',
      this.password = '',
      this.showErrorMessages = false});

  @override
  @JsonKey()
  final String customerId;
  @override
  @JsonKey()
  final String password;
  @override
  @JsonKey()
  final bool showErrorMessages;

  @override
  String toString() {
    return 'LoginState.initial(customerId: $customerId, password: $password, showErrorMessages: $showErrorMessages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginInitialImpl &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, customerId, password, showErrorMessages);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginInitialImplCopyWith<_$LoginInitialImpl> get copyWith =>
      __$$LoginInitialImplCopyWithImpl<_$LoginInitialImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String customerId, String password, bool showErrorMessages)
        initial,
    required TResult Function(
            String customerId, String password, bool showErrorMessages)
        inputChanged,
    required TResult Function(
            String customerId, String password, bool showErrorMessages)
        loading,
    required TResult Function(String customerId, String password,
            String twoFactorToken, String twoFactorCode, bool showErrorMessages)
        requires2FA,
    required TResult Function(String customerId, String password,
            String twoFactorToken, String twoFactorCode, bool showErrorMessages)
        verifying2FA,
    required TResult Function(Either<Failure, LoginEntity> result,
            String customerId, String password, bool showErrorMessages)
        result,
  }) {
    return initial(customerId, password, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String customerId, String password, bool showErrorMessages)?
        initial,
    TResult? Function(
            String customerId, String password, bool showErrorMessages)?
        inputChanged,
    TResult? Function(
            String customerId, String password, bool showErrorMessages)?
        loading,
    TResult? Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        requires2FA,
    TResult? Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        verifying2FA,
    TResult? Function(Either<Failure, LoginEntity> result, String customerId,
            String password, bool showErrorMessages)?
        result,
  }) {
    return initial?.call(customerId, password, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String customerId, String password, bool showErrorMessages)?
        initial,
    TResult Function(
            String customerId, String password, bool showErrorMessages)?
        inputChanged,
    TResult Function(
            String customerId, String password, bool showErrorMessages)?
        loading,
    TResult Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        requires2FA,
    TResult Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        verifying2FA,
    TResult Function(Either<Failure, LoginEntity> result, String customerId,
            String password, bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(customerId, password, showErrorMessages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoginInitial value) initial,
    required TResult Function(LoginInputChanged value) inputChanged,
    required TResult Function(LoginLoading value) loading,
    required TResult Function(LoginRequires2FA value) requires2FA,
    required TResult Function(LoginVerifying2FA value) verifying2FA,
    required TResult Function(LoginResult value) result,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoginInitial value)? initial,
    TResult? Function(LoginInputChanged value)? inputChanged,
    TResult? Function(LoginLoading value)? loading,
    TResult? Function(LoginRequires2FA value)? requires2FA,
    TResult? Function(LoginVerifying2FA value)? verifying2FA,
    TResult? Function(LoginResult value)? result,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoginInitial value)? initial,
    TResult Function(LoginInputChanged value)? inputChanged,
    TResult Function(LoginLoading value)? loading,
    TResult Function(LoginRequires2FA value)? requires2FA,
    TResult Function(LoginVerifying2FA value)? verifying2FA,
    TResult Function(LoginResult value)? result,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class LoginInitial implements LoginState {
  const factory LoginInitial(
      {final String customerId,
      final String password,
      final bool showErrorMessages}) = _$LoginInitialImpl;

  @override
  String get customerId;
  @override
  String get password;
  @override
  bool get showErrorMessages;
  @override
  @JsonKey(ignore: true)
  _$$LoginInitialImplCopyWith<_$LoginInitialImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoginInputChangedImplCopyWith<$Res>
    implements $LoginStateCopyWith<$Res> {
  factory _$$LoginInputChangedImplCopyWith(_$LoginInputChangedImpl value,
          $Res Function(_$LoginInputChangedImpl) then) =
      __$$LoginInputChangedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String customerId, String password, bool showErrorMessages});
}

/// @nodoc
class __$$LoginInputChangedImplCopyWithImpl<$Res>
    extends _$LoginStateCopyWithImpl<$Res, _$LoginInputChangedImpl>
    implements _$$LoginInputChangedImplCopyWith<$Res> {
  __$$LoginInputChangedImplCopyWithImpl(_$LoginInputChangedImpl _value,
      $Res Function(_$LoginInputChangedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? customerId = null,
    Object? password = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_$LoginInputChangedImpl(
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$LoginInputChangedImpl implements LoginInputChanged {
  const _$LoginInputChangedImpl(
      {required this.customerId,
      required this.password,
      required this.showErrorMessages});

  @override
  final String customerId;
  @override
  final String password;
  @override
  final bool showErrorMessages;

  @override
  String toString() {
    return 'LoginState.inputChanged(customerId: $customerId, password: $password, showErrorMessages: $showErrorMessages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginInputChangedImpl &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, customerId, password, showErrorMessages);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginInputChangedImplCopyWith<_$LoginInputChangedImpl> get copyWith =>
      __$$LoginInputChangedImplCopyWithImpl<_$LoginInputChangedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String customerId, String password, bool showErrorMessages)
        initial,
    required TResult Function(
            String customerId, String password, bool showErrorMessages)
        inputChanged,
    required TResult Function(
            String customerId, String password, bool showErrorMessages)
        loading,
    required TResult Function(String customerId, String password,
            String twoFactorToken, String twoFactorCode, bool showErrorMessages)
        requires2FA,
    required TResult Function(String customerId, String password,
            String twoFactorToken, String twoFactorCode, bool showErrorMessages)
        verifying2FA,
    required TResult Function(Either<Failure, LoginEntity> result,
            String customerId, String password, bool showErrorMessages)
        result,
  }) {
    return inputChanged(customerId, password, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String customerId, String password, bool showErrorMessages)?
        initial,
    TResult? Function(
            String customerId, String password, bool showErrorMessages)?
        inputChanged,
    TResult? Function(
            String customerId, String password, bool showErrorMessages)?
        loading,
    TResult? Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        requires2FA,
    TResult? Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        verifying2FA,
    TResult? Function(Either<Failure, LoginEntity> result, String customerId,
            String password, bool showErrorMessages)?
        result,
  }) {
    return inputChanged?.call(customerId, password, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String customerId, String password, bool showErrorMessages)?
        initial,
    TResult Function(
            String customerId, String password, bool showErrorMessages)?
        inputChanged,
    TResult Function(
            String customerId, String password, bool showErrorMessages)?
        loading,
    TResult Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        requires2FA,
    TResult Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        verifying2FA,
    TResult Function(Either<Failure, LoginEntity> result, String customerId,
            String password, bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) {
    if (inputChanged != null) {
      return inputChanged(customerId, password, showErrorMessages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoginInitial value) initial,
    required TResult Function(LoginInputChanged value) inputChanged,
    required TResult Function(LoginLoading value) loading,
    required TResult Function(LoginRequires2FA value) requires2FA,
    required TResult Function(LoginVerifying2FA value) verifying2FA,
    required TResult Function(LoginResult value) result,
  }) {
    return inputChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoginInitial value)? initial,
    TResult? Function(LoginInputChanged value)? inputChanged,
    TResult? Function(LoginLoading value)? loading,
    TResult? Function(LoginRequires2FA value)? requires2FA,
    TResult? Function(LoginVerifying2FA value)? verifying2FA,
    TResult? Function(LoginResult value)? result,
  }) {
    return inputChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoginInitial value)? initial,
    TResult Function(LoginInputChanged value)? inputChanged,
    TResult Function(LoginLoading value)? loading,
    TResult Function(LoginRequires2FA value)? requires2FA,
    TResult Function(LoginVerifying2FA value)? verifying2FA,
    TResult Function(LoginResult value)? result,
    required TResult orElse(),
  }) {
    if (inputChanged != null) {
      return inputChanged(this);
    }
    return orElse();
  }
}

abstract class LoginInputChanged implements LoginState {
  const factory LoginInputChanged(
      {required final String customerId,
      required final String password,
      required final bool showErrorMessages}) = _$LoginInputChangedImpl;

  @override
  String get customerId;
  @override
  String get password;
  @override
  bool get showErrorMessages;
  @override
  @JsonKey(ignore: true)
  _$$LoginInputChangedImplCopyWith<_$LoginInputChangedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoginLoadingImplCopyWith<$Res>
    implements $LoginStateCopyWith<$Res> {
  factory _$$LoginLoadingImplCopyWith(
          _$LoginLoadingImpl value, $Res Function(_$LoginLoadingImpl) then) =
      __$$LoginLoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String customerId, String password, bool showErrorMessages});
}

/// @nodoc
class __$$LoginLoadingImplCopyWithImpl<$Res>
    extends _$LoginStateCopyWithImpl<$Res, _$LoginLoadingImpl>
    implements _$$LoginLoadingImplCopyWith<$Res> {
  __$$LoginLoadingImplCopyWithImpl(
      _$LoginLoadingImpl _value, $Res Function(_$LoginLoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? customerId = null,
    Object? password = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_$LoginLoadingImpl(
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$LoginLoadingImpl implements LoginLoading {
  const _$LoginLoadingImpl(
      {required this.customerId,
      required this.password,
      required this.showErrorMessages});

  @override
  final String customerId;
  @override
  final String password;
  @override
  final bool showErrorMessages;

  @override
  String toString() {
    return 'LoginState.loading(customerId: $customerId, password: $password, showErrorMessages: $showErrorMessages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginLoadingImpl &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, customerId, password, showErrorMessages);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginLoadingImplCopyWith<_$LoginLoadingImpl> get copyWith =>
      __$$LoginLoadingImplCopyWithImpl<_$LoginLoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String customerId, String password, bool showErrorMessages)
        initial,
    required TResult Function(
            String customerId, String password, bool showErrorMessages)
        inputChanged,
    required TResult Function(
            String customerId, String password, bool showErrorMessages)
        loading,
    required TResult Function(String customerId, String password,
            String twoFactorToken, String twoFactorCode, bool showErrorMessages)
        requires2FA,
    required TResult Function(String customerId, String password,
            String twoFactorToken, String twoFactorCode, bool showErrorMessages)
        verifying2FA,
    required TResult Function(Either<Failure, LoginEntity> result,
            String customerId, String password, bool showErrorMessages)
        result,
  }) {
    return loading(customerId, password, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String customerId, String password, bool showErrorMessages)?
        initial,
    TResult? Function(
            String customerId, String password, bool showErrorMessages)?
        inputChanged,
    TResult? Function(
            String customerId, String password, bool showErrorMessages)?
        loading,
    TResult? Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        requires2FA,
    TResult? Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        verifying2FA,
    TResult? Function(Either<Failure, LoginEntity> result, String customerId,
            String password, bool showErrorMessages)?
        result,
  }) {
    return loading?.call(customerId, password, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String customerId, String password, bool showErrorMessages)?
        initial,
    TResult Function(
            String customerId, String password, bool showErrorMessages)?
        inputChanged,
    TResult Function(
            String customerId, String password, bool showErrorMessages)?
        loading,
    TResult Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        requires2FA,
    TResult Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        verifying2FA,
    TResult Function(Either<Failure, LoginEntity> result, String customerId,
            String password, bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(customerId, password, showErrorMessages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoginInitial value) initial,
    required TResult Function(LoginInputChanged value) inputChanged,
    required TResult Function(LoginLoading value) loading,
    required TResult Function(LoginRequires2FA value) requires2FA,
    required TResult Function(LoginVerifying2FA value) verifying2FA,
    required TResult Function(LoginResult value) result,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoginInitial value)? initial,
    TResult? Function(LoginInputChanged value)? inputChanged,
    TResult? Function(LoginLoading value)? loading,
    TResult? Function(LoginRequires2FA value)? requires2FA,
    TResult? Function(LoginVerifying2FA value)? verifying2FA,
    TResult? Function(LoginResult value)? result,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoginInitial value)? initial,
    TResult Function(LoginInputChanged value)? inputChanged,
    TResult Function(LoginLoading value)? loading,
    TResult Function(LoginRequires2FA value)? requires2FA,
    TResult Function(LoginVerifying2FA value)? verifying2FA,
    TResult Function(LoginResult value)? result,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class LoginLoading implements LoginState {
  const factory LoginLoading(
      {required final String customerId,
      required final String password,
      required final bool showErrorMessages}) = _$LoginLoadingImpl;

  @override
  String get customerId;
  @override
  String get password;
  @override
  bool get showErrorMessages;
  @override
  @JsonKey(ignore: true)
  _$$LoginLoadingImplCopyWith<_$LoginLoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoginRequires2FAImplCopyWith<$Res>
    implements $LoginStateCopyWith<$Res> {
  factory _$$LoginRequires2FAImplCopyWith(_$LoginRequires2FAImpl value,
          $Res Function(_$LoginRequires2FAImpl) then) =
      __$$LoginRequires2FAImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String customerId,
      String password,
      String twoFactorToken,
      String twoFactorCode,
      bool showErrorMessages});
}

/// @nodoc
class __$$LoginRequires2FAImplCopyWithImpl<$Res>
    extends _$LoginStateCopyWithImpl<$Res, _$LoginRequires2FAImpl>
    implements _$$LoginRequires2FAImplCopyWith<$Res> {
  __$$LoginRequires2FAImplCopyWithImpl(_$LoginRequires2FAImpl _value,
      $Res Function(_$LoginRequires2FAImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? customerId = null,
    Object? password = null,
    Object? twoFactorToken = null,
    Object? twoFactorCode = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_$LoginRequires2FAImpl(
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      twoFactorToken: null == twoFactorToken
          ? _value.twoFactorToken
          : twoFactorToken // ignore: cast_nullable_to_non_nullable
              as String,
      twoFactorCode: null == twoFactorCode
          ? _value.twoFactorCode
          : twoFactorCode // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$LoginRequires2FAImpl implements LoginRequires2FA {
  const _$LoginRequires2FAImpl(
      {required this.customerId,
      required this.password,
      required this.twoFactorToken,
      this.twoFactorCode = '',
      this.showErrorMessages = false});

  @override
  final String customerId;
  @override
  final String password;
  @override
  final String twoFactorToken;
  @override
  @JsonKey()
  final String twoFactorCode;
  @override
  @JsonKey()
  final bool showErrorMessages;

  @override
  String toString() {
    return 'LoginState.requires2FA(customerId: $customerId, password: $password, twoFactorToken: $twoFactorToken, twoFactorCode: $twoFactorCode, showErrorMessages: $showErrorMessages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginRequires2FAImpl &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.twoFactorToken, twoFactorToken) ||
                other.twoFactorToken == twoFactorToken) &&
            (identical(other.twoFactorCode, twoFactorCode) ||
                other.twoFactorCode == twoFactorCode) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages));
  }

  @override
  int get hashCode => Object.hash(runtimeType, customerId, password,
      twoFactorToken, twoFactorCode, showErrorMessages);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginRequires2FAImplCopyWith<_$LoginRequires2FAImpl> get copyWith =>
      __$$LoginRequires2FAImplCopyWithImpl<_$LoginRequires2FAImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String customerId, String password, bool showErrorMessages)
        initial,
    required TResult Function(
            String customerId, String password, bool showErrorMessages)
        inputChanged,
    required TResult Function(
            String customerId, String password, bool showErrorMessages)
        loading,
    required TResult Function(String customerId, String password,
            String twoFactorToken, String twoFactorCode, bool showErrorMessages)
        requires2FA,
    required TResult Function(String customerId, String password,
            String twoFactorToken, String twoFactorCode, bool showErrorMessages)
        verifying2FA,
    required TResult Function(Either<Failure, LoginEntity> result,
            String customerId, String password, bool showErrorMessages)
        result,
  }) {
    return requires2FA(
        customerId, password, twoFactorToken, twoFactorCode, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String customerId, String password, bool showErrorMessages)?
        initial,
    TResult? Function(
            String customerId, String password, bool showErrorMessages)?
        inputChanged,
    TResult? Function(
            String customerId, String password, bool showErrorMessages)?
        loading,
    TResult? Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        requires2FA,
    TResult? Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        verifying2FA,
    TResult? Function(Either<Failure, LoginEntity> result, String customerId,
            String password, bool showErrorMessages)?
        result,
  }) {
    return requires2FA?.call(
        customerId, password, twoFactorToken, twoFactorCode, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String customerId, String password, bool showErrorMessages)?
        initial,
    TResult Function(
            String customerId, String password, bool showErrorMessages)?
        inputChanged,
    TResult Function(
            String customerId, String password, bool showErrorMessages)?
        loading,
    TResult Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        requires2FA,
    TResult Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        verifying2FA,
    TResult Function(Either<Failure, LoginEntity> result, String customerId,
            String password, bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) {
    if (requires2FA != null) {
      return requires2FA(customerId, password, twoFactorToken, twoFactorCode,
          showErrorMessages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoginInitial value) initial,
    required TResult Function(LoginInputChanged value) inputChanged,
    required TResult Function(LoginLoading value) loading,
    required TResult Function(LoginRequires2FA value) requires2FA,
    required TResult Function(LoginVerifying2FA value) verifying2FA,
    required TResult Function(LoginResult value) result,
  }) {
    return requires2FA(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoginInitial value)? initial,
    TResult? Function(LoginInputChanged value)? inputChanged,
    TResult? Function(LoginLoading value)? loading,
    TResult? Function(LoginRequires2FA value)? requires2FA,
    TResult? Function(LoginVerifying2FA value)? verifying2FA,
    TResult? Function(LoginResult value)? result,
  }) {
    return requires2FA?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoginInitial value)? initial,
    TResult Function(LoginInputChanged value)? inputChanged,
    TResult Function(LoginLoading value)? loading,
    TResult Function(LoginRequires2FA value)? requires2FA,
    TResult Function(LoginVerifying2FA value)? verifying2FA,
    TResult Function(LoginResult value)? result,
    required TResult orElse(),
  }) {
    if (requires2FA != null) {
      return requires2FA(this);
    }
    return orElse();
  }
}

abstract class LoginRequires2FA implements LoginState {
  const factory LoginRequires2FA(
      {required final String customerId,
      required final String password,
      required final String twoFactorToken,
      final String twoFactorCode,
      final bool showErrorMessages}) = _$LoginRequires2FAImpl;

  @override
  String get customerId;
  @override
  String get password;
  String get twoFactorToken;
  String get twoFactorCode;
  @override
  bool get showErrorMessages;
  @override
  @JsonKey(ignore: true)
  _$$LoginRequires2FAImplCopyWith<_$LoginRequires2FAImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoginVerifying2FAImplCopyWith<$Res>
    implements $LoginStateCopyWith<$Res> {
  factory _$$LoginVerifying2FAImplCopyWith(_$LoginVerifying2FAImpl value,
          $Res Function(_$LoginVerifying2FAImpl) then) =
      __$$LoginVerifying2FAImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String customerId,
      String password,
      String twoFactorToken,
      String twoFactorCode,
      bool showErrorMessages});
}

/// @nodoc
class __$$LoginVerifying2FAImplCopyWithImpl<$Res>
    extends _$LoginStateCopyWithImpl<$Res, _$LoginVerifying2FAImpl>
    implements _$$LoginVerifying2FAImplCopyWith<$Res> {
  __$$LoginVerifying2FAImplCopyWithImpl(_$LoginVerifying2FAImpl _value,
      $Res Function(_$LoginVerifying2FAImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? customerId = null,
    Object? password = null,
    Object? twoFactorToken = null,
    Object? twoFactorCode = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_$LoginVerifying2FAImpl(
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      twoFactorToken: null == twoFactorToken
          ? _value.twoFactorToken
          : twoFactorToken // ignore: cast_nullable_to_non_nullable
              as String,
      twoFactorCode: null == twoFactorCode
          ? _value.twoFactorCode
          : twoFactorCode // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$LoginVerifying2FAImpl implements LoginVerifying2FA {
  const _$LoginVerifying2FAImpl(
      {required this.customerId,
      required this.password,
      required this.twoFactorToken,
      required this.twoFactorCode,
      required this.showErrorMessages});

  @override
  final String customerId;
  @override
  final String password;
  @override
  final String twoFactorToken;
  @override
  final String twoFactorCode;
  @override
  final bool showErrorMessages;

  @override
  String toString() {
    return 'LoginState.verifying2FA(customerId: $customerId, password: $password, twoFactorToken: $twoFactorToken, twoFactorCode: $twoFactorCode, showErrorMessages: $showErrorMessages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginVerifying2FAImpl &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.twoFactorToken, twoFactorToken) ||
                other.twoFactorToken == twoFactorToken) &&
            (identical(other.twoFactorCode, twoFactorCode) ||
                other.twoFactorCode == twoFactorCode) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages));
  }

  @override
  int get hashCode => Object.hash(runtimeType, customerId, password,
      twoFactorToken, twoFactorCode, showErrorMessages);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginVerifying2FAImplCopyWith<_$LoginVerifying2FAImpl> get copyWith =>
      __$$LoginVerifying2FAImplCopyWithImpl<_$LoginVerifying2FAImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String customerId, String password, bool showErrorMessages)
        initial,
    required TResult Function(
            String customerId, String password, bool showErrorMessages)
        inputChanged,
    required TResult Function(
            String customerId, String password, bool showErrorMessages)
        loading,
    required TResult Function(String customerId, String password,
            String twoFactorToken, String twoFactorCode, bool showErrorMessages)
        requires2FA,
    required TResult Function(String customerId, String password,
            String twoFactorToken, String twoFactorCode, bool showErrorMessages)
        verifying2FA,
    required TResult Function(Either<Failure, LoginEntity> result,
            String customerId, String password, bool showErrorMessages)
        result,
  }) {
    return verifying2FA(
        customerId, password, twoFactorToken, twoFactorCode, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String customerId, String password, bool showErrorMessages)?
        initial,
    TResult? Function(
            String customerId, String password, bool showErrorMessages)?
        inputChanged,
    TResult? Function(
            String customerId, String password, bool showErrorMessages)?
        loading,
    TResult? Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        requires2FA,
    TResult? Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        verifying2FA,
    TResult? Function(Either<Failure, LoginEntity> result, String customerId,
            String password, bool showErrorMessages)?
        result,
  }) {
    return verifying2FA?.call(
        customerId, password, twoFactorToken, twoFactorCode, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String customerId, String password, bool showErrorMessages)?
        initial,
    TResult Function(
            String customerId, String password, bool showErrorMessages)?
        inputChanged,
    TResult Function(
            String customerId, String password, bool showErrorMessages)?
        loading,
    TResult Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        requires2FA,
    TResult Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        verifying2FA,
    TResult Function(Either<Failure, LoginEntity> result, String customerId,
            String password, bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) {
    if (verifying2FA != null) {
      return verifying2FA(customerId, password, twoFactorToken, twoFactorCode,
          showErrorMessages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoginInitial value) initial,
    required TResult Function(LoginInputChanged value) inputChanged,
    required TResult Function(LoginLoading value) loading,
    required TResult Function(LoginRequires2FA value) requires2FA,
    required TResult Function(LoginVerifying2FA value) verifying2FA,
    required TResult Function(LoginResult value) result,
  }) {
    return verifying2FA(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoginInitial value)? initial,
    TResult? Function(LoginInputChanged value)? inputChanged,
    TResult? Function(LoginLoading value)? loading,
    TResult? Function(LoginRequires2FA value)? requires2FA,
    TResult? Function(LoginVerifying2FA value)? verifying2FA,
    TResult? Function(LoginResult value)? result,
  }) {
    return verifying2FA?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoginInitial value)? initial,
    TResult Function(LoginInputChanged value)? inputChanged,
    TResult Function(LoginLoading value)? loading,
    TResult Function(LoginRequires2FA value)? requires2FA,
    TResult Function(LoginVerifying2FA value)? verifying2FA,
    TResult Function(LoginResult value)? result,
    required TResult orElse(),
  }) {
    if (verifying2FA != null) {
      return verifying2FA(this);
    }
    return orElse();
  }
}

abstract class LoginVerifying2FA implements LoginState {
  const factory LoginVerifying2FA(
      {required final String customerId,
      required final String password,
      required final String twoFactorToken,
      required final String twoFactorCode,
      required final bool showErrorMessages}) = _$LoginVerifying2FAImpl;

  @override
  String get customerId;
  @override
  String get password;
  String get twoFactorToken;
  String get twoFactorCode;
  @override
  bool get showErrorMessages;
  @override
  @JsonKey(ignore: true)
  _$$LoginVerifying2FAImplCopyWith<_$LoginVerifying2FAImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoginResultImplCopyWith<$Res>
    implements $LoginStateCopyWith<$Res> {
  factory _$$LoginResultImplCopyWith(
          _$LoginResultImpl value, $Res Function(_$LoginResultImpl) then) =
      __$$LoginResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Either<Failure, LoginEntity> result,
      String customerId,
      String password,
      bool showErrorMessages});
}

/// @nodoc
class __$$LoginResultImplCopyWithImpl<$Res>
    extends _$LoginStateCopyWithImpl<$Res, _$LoginResultImpl>
    implements _$$LoginResultImplCopyWith<$Res> {
  __$$LoginResultImplCopyWithImpl(
      _$LoginResultImpl _value, $Res Function(_$LoginResultImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? result = null,
    Object? customerId = null,
    Object? password = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_$LoginResultImpl(
      null == result
          ? _value.result
          : result // ignore: cast_nullable_to_non_nullable
              as Either<Failure, LoginEntity>,
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$LoginResultImpl implements LoginResult {
  const _$LoginResultImpl(this.result,
      {required this.customerId,
      required this.password,
      required this.showErrorMessages});

  @override
  final Either<Failure, LoginEntity> result;
  @override
  final String customerId;
  @override
  final String password;
  @override
  final bool showErrorMessages;

  @override
  String toString() {
    return 'LoginState.result(result: $result, customerId: $customerId, password: $password, showErrorMessages: $showErrorMessages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginResultImpl &&
            (identical(other.result, result) || other.result == result) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, result, customerId, password, showErrorMessages);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginResultImplCopyWith<_$LoginResultImpl> get copyWith =>
      __$$LoginResultImplCopyWithImpl<_$LoginResultImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String customerId, String password, bool showErrorMessages)
        initial,
    required TResult Function(
            String customerId, String password, bool showErrorMessages)
        inputChanged,
    required TResult Function(
            String customerId, String password, bool showErrorMessages)
        loading,
    required TResult Function(String customerId, String password,
            String twoFactorToken, String twoFactorCode, bool showErrorMessages)
        requires2FA,
    required TResult Function(String customerId, String password,
            String twoFactorToken, String twoFactorCode, bool showErrorMessages)
        verifying2FA,
    required TResult Function(Either<Failure, LoginEntity> result,
            String customerId, String password, bool showErrorMessages)
        result,
  }) {
    return result(this.result, customerId, password, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String customerId, String password, bool showErrorMessages)?
        initial,
    TResult? Function(
            String customerId, String password, bool showErrorMessages)?
        inputChanged,
    TResult? Function(
            String customerId, String password, bool showErrorMessages)?
        loading,
    TResult? Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        requires2FA,
    TResult? Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        verifying2FA,
    TResult? Function(Either<Failure, LoginEntity> result, String customerId,
            String password, bool showErrorMessages)?
        result,
  }) {
    return result?.call(this.result, customerId, password, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String customerId, String password, bool showErrorMessages)?
        initial,
    TResult Function(
            String customerId, String password, bool showErrorMessages)?
        inputChanged,
    TResult Function(
            String customerId, String password, bool showErrorMessages)?
        loading,
    TResult Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        requires2FA,
    TResult Function(String customerId, String password, String twoFactorToken,
            String twoFactorCode, bool showErrorMessages)?
        verifying2FA,
    TResult Function(Either<Failure, LoginEntity> result, String customerId,
            String password, bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) {
    if (result != null) {
      return result(this.result, customerId, password, showErrorMessages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoginInitial value) initial,
    required TResult Function(LoginInputChanged value) inputChanged,
    required TResult Function(LoginLoading value) loading,
    required TResult Function(LoginRequires2FA value) requires2FA,
    required TResult Function(LoginVerifying2FA value) verifying2FA,
    required TResult Function(LoginResult value) result,
  }) {
    return result(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoginInitial value)? initial,
    TResult? Function(LoginInputChanged value)? inputChanged,
    TResult? Function(LoginLoading value)? loading,
    TResult? Function(LoginRequires2FA value)? requires2FA,
    TResult? Function(LoginVerifying2FA value)? verifying2FA,
    TResult? Function(LoginResult value)? result,
  }) {
    return result?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoginInitial value)? initial,
    TResult Function(LoginInputChanged value)? inputChanged,
    TResult Function(LoginLoading value)? loading,
    TResult Function(LoginRequires2FA value)? requires2FA,
    TResult Function(LoginVerifying2FA value)? verifying2FA,
    TResult Function(LoginResult value)? result,
    required TResult orElse(),
  }) {
    if (result != null) {
      return result(this);
    }
    return orElse();
  }
}

abstract class LoginResult implements LoginState {
  const factory LoginResult(final Either<Failure, LoginEntity> result,
      {required final String customerId,
      required final String password,
      required final bool showErrorMessages}) = _$LoginResultImpl;

  Either<Failure, LoginEntity> get result;
  @override
  String get customerId;
  @override
  String get password;
  @override
  bool get showErrorMessages;
  @override
  @JsonKey(ignore: true)
  _$$LoginResultImplCopyWith<_$LoginResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
