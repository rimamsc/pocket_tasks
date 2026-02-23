// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'set_password_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SetPasswordState {
  String get password => throw _privateConstructorUsedError;
  String get confirmPassword => throw _privateConstructorUsedError;
  bool get showErrorMessages => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String password, String confirmPassword, bool showErrorMessages)
        initial,
    required TResult Function(
            String password, String confirmPassword, bool showErrorMessages)
        inputChanged,
    required TResult Function(
            String password, String confirmPassword, bool showErrorMessages)
        loading,
    required TResult Function(Either<Failure, VerifyOtpEntity> result,
            String password, String confirmPassword, bool showErrorMessages)
        result,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String password, String confirmPassword, bool showErrorMessages)?
        initial,
    TResult? Function(
            String password, String confirmPassword, bool showErrorMessages)?
        inputChanged,
    TResult? Function(
            String password, String confirmPassword, bool showErrorMessages)?
        loading,
    TResult? Function(Either<Failure, VerifyOtpEntity> result, String password,
            String confirmPassword, bool showErrorMessages)?
        result,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String password, String confirmPassword, bool showErrorMessages)?
        initial,
    TResult Function(
            String password, String confirmPassword, bool showErrorMessages)?
        inputChanged,
    TResult Function(
            String password, String confirmPassword, bool showErrorMessages)?
        loading,
    TResult Function(Either<Failure, VerifyOtpEntity> result, String password,
            String confirmPassword, bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SetPasswordInitial value) initial,
    required TResult Function(SetPasswordInputChanged value) inputChanged,
    required TResult Function(SetPasswordLoading value) loading,
    required TResult Function(SetPasswordResult value) result,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SetPasswordInitial value)? initial,
    TResult? Function(SetPasswordInputChanged value)? inputChanged,
    TResult? Function(SetPasswordLoading value)? loading,
    TResult? Function(SetPasswordResult value)? result,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SetPasswordInitial value)? initial,
    TResult Function(SetPasswordInputChanged value)? inputChanged,
    TResult Function(SetPasswordLoading value)? loading,
    TResult Function(SetPasswordResult value)? result,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $SetPasswordStateCopyWith<SetPasswordState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SetPasswordStateCopyWith<$Res> {
  factory $SetPasswordStateCopyWith(
          SetPasswordState value, $Res Function(SetPasswordState) then) =
      _$SetPasswordStateCopyWithImpl<$Res, SetPasswordState>;
  @useResult
  $Res call({String password, String confirmPassword, bool showErrorMessages});
}

/// @nodoc
class _$SetPasswordStateCopyWithImpl<$Res, $Val extends SetPasswordState>
    implements $SetPasswordStateCopyWith<$Res> {
  _$SetPasswordStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? password = null,
    Object? confirmPassword = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_value.copyWith(
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      confirmPassword: null == confirmPassword
          ? _value.confirmPassword
          : confirmPassword // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SetPasswordInitialImplCopyWith<$Res>
    implements $SetPasswordStateCopyWith<$Res> {
  factory _$$SetPasswordInitialImplCopyWith(_$SetPasswordInitialImpl value,
          $Res Function(_$SetPasswordInitialImpl) then) =
      __$$SetPasswordInitialImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String password, String confirmPassword, bool showErrorMessages});
}

/// @nodoc
class __$$SetPasswordInitialImplCopyWithImpl<$Res>
    extends _$SetPasswordStateCopyWithImpl<$Res, _$SetPasswordInitialImpl>
    implements _$$SetPasswordInitialImplCopyWith<$Res> {
  __$$SetPasswordInitialImplCopyWithImpl(_$SetPasswordInitialImpl _value,
      $Res Function(_$SetPasswordInitialImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? password = null,
    Object? confirmPassword = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_$SetPasswordInitialImpl(
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      confirmPassword: null == confirmPassword
          ? _value.confirmPassword
          : confirmPassword // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$SetPasswordInitialImpl implements SetPasswordInitial {
  const _$SetPasswordInitialImpl(
      {this.password = '',
      this.confirmPassword = '',
      this.showErrorMessages = false});

  @override
  @JsonKey()
  final String password;
  @override
  @JsonKey()
  final String confirmPassword;
  @override
  @JsonKey()
  final bool showErrorMessages;

  @override
  String toString() {
    return 'SetPasswordState.initial(password: $password, confirmPassword: $confirmPassword, showErrorMessages: $showErrorMessages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetPasswordInitialImpl &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.confirmPassword, confirmPassword) ||
                other.confirmPassword == confirmPassword) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, password, confirmPassword, showErrorMessages);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SetPasswordInitialImplCopyWith<_$SetPasswordInitialImpl> get copyWith =>
      __$$SetPasswordInitialImplCopyWithImpl<_$SetPasswordInitialImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String password, String confirmPassword, bool showErrorMessages)
        initial,
    required TResult Function(
            String password, String confirmPassword, bool showErrorMessages)
        inputChanged,
    required TResult Function(
            String password, String confirmPassword, bool showErrorMessages)
        loading,
    required TResult Function(Either<Failure, VerifyOtpEntity> result,
            String password, String confirmPassword, bool showErrorMessages)
        result,
  }) {
    return initial(password, confirmPassword, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String password, String confirmPassword, bool showErrorMessages)?
        initial,
    TResult? Function(
            String password, String confirmPassword, bool showErrorMessages)?
        inputChanged,
    TResult? Function(
            String password, String confirmPassword, bool showErrorMessages)?
        loading,
    TResult? Function(Either<Failure, VerifyOtpEntity> result, String password,
            String confirmPassword, bool showErrorMessages)?
        result,
  }) {
    return initial?.call(password, confirmPassword, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String password, String confirmPassword, bool showErrorMessages)?
        initial,
    TResult Function(
            String password, String confirmPassword, bool showErrorMessages)?
        inputChanged,
    TResult Function(
            String password, String confirmPassword, bool showErrorMessages)?
        loading,
    TResult Function(Either<Failure, VerifyOtpEntity> result, String password,
            String confirmPassword, bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(password, confirmPassword, showErrorMessages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SetPasswordInitial value) initial,
    required TResult Function(SetPasswordInputChanged value) inputChanged,
    required TResult Function(SetPasswordLoading value) loading,
    required TResult Function(SetPasswordResult value) result,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SetPasswordInitial value)? initial,
    TResult? Function(SetPasswordInputChanged value)? inputChanged,
    TResult? Function(SetPasswordLoading value)? loading,
    TResult? Function(SetPasswordResult value)? result,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SetPasswordInitial value)? initial,
    TResult Function(SetPasswordInputChanged value)? inputChanged,
    TResult Function(SetPasswordLoading value)? loading,
    TResult Function(SetPasswordResult value)? result,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class SetPasswordInitial implements SetPasswordState {
  const factory SetPasswordInitial(
      {final String password,
      final String confirmPassword,
      final bool showErrorMessages}) = _$SetPasswordInitialImpl;

  @override
  String get password;
  @override
  String get confirmPassword;
  @override
  bool get showErrorMessages;
  @override
  @JsonKey(ignore: true)
  _$$SetPasswordInitialImplCopyWith<_$SetPasswordInitialImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SetPasswordInputChangedImplCopyWith<$Res>
    implements $SetPasswordStateCopyWith<$Res> {
  factory _$$SetPasswordInputChangedImplCopyWith(
          _$SetPasswordInputChangedImpl value,
          $Res Function(_$SetPasswordInputChangedImpl) then) =
      __$$SetPasswordInputChangedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String password, String confirmPassword, bool showErrorMessages});
}

/// @nodoc
class __$$SetPasswordInputChangedImplCopyWithImpl<$Res>
    extends _$SetPasswordStateCopyWithImpl<$Res, _$SetPasswordInputChangedImpl>
    implements _$$SetPasswordInputChangedImplCopyWith<$Res> {
  __$$SetPasswordInputChangedImplCopyWithImpl(
      _$SetPasswordInputChangedImpl _value,
      $Res Function(_$SetPasswordInputChangedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? password = null,
    Object? confirmPassword = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_$SetPasswordInputChangedImpl(
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      confirmPassword: null == confirmPassword
          ? _value.confirmPassword
          : confirmPassword // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$SetPasswordInputChangedImpl implements SetPasswordInputChanged {
  const _$SetPasswordInputChangedImpl(
      {required this.password,
      required this.confirmPassword,
      required this.showErrorMessages});

  @override
  final String password;
  @override
  final String confirmPassword;
  @override
  final bool showErrorMessages;

  @override
  String toString() {
    return 'SetPasswordState.inputChanged(password: $password, confirmPassword: $confirmPassword, showErrorMessages: $showErrorMessages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetPasswordInputChangedImpl &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.confirmPassword, confirmPassword) ||
                other.confirmPassword == confirmPassword) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, password, confirmPassword, showErrorMessages);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SetPasswordInputChangedImplCopyWith<_$SetPasswordInputChangedImpl>
      get copyWith => __$$SetPasswordInputChangedImplCopyWithImpl<
          _$SetPasswordInputChangedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String password, String confirmPassword, bool showErrorMessages)
        initial,
    required TResult Function(
            String password, String confirmPassword, bool showErrorMessages)
        inputChanged,
    required TResult Function(
            String password, String confirmPassword, bool showErrorMessages)
        loading,
    required TResult Function(Either<Failure, VerifyOtpEntity> result,
            String password, String confirmPassword, bool showErrorMessages)
        result,
  }) {
    return inputChanged(password, confirmPassword, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String password, String confirmPassword, bool showErrorMessages)?
        initial,
    TResult? Function(
            String password, String confirmPassword, bool showErrorMessages)?
        inputChanged,
    TResult? Function(
            String password, String confirmPassword, bool showErrorMessages)?
        loading,
    TResult? Function(Either<Failure, VerifyOtpEntity> result, String password,
            String confirmPassword, bool showErrorMessages)?
        result,
  }) {
    return inputChanged?.call(password, confirmPassword, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String password, String confirmPassword, bool showErrorMessages)?
        initial,
    TResult Function(
            String password, String confirmPassword, bool showErrorMessages)?
        inputChanged,
    TResult Function(
            String password, String confirmPassword, bool showErrorMessages)?
        loading,
    TResult Function(Either<Failure, VerifyOtpEntity> result, String password,
            String confirmPassword, bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) {
    if (inputChanged != null) {
      return inputChanged(password, confirmPassword, showErrorMessages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SetPasswordInitial value) initial,
    required TResult Function(SetPasswordInputChanged value) inputChanged,
    required TResult Function(SetPasswordLoading value) loading,
    required TResult Function(SetPasswordResult value) result,
  }) {
    return inputChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SetPasswordInitial value)? initial,
    TResult? Function(SetPasswordInputChanged value)? inputChanged,
    TResult? Function(SetPasswordLoading value)? loading,
    TResult? Function(SetPasswordResult value)? result,
  }) {
    return inputChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SetPasswordInitial value)? initial,
    TResult Function(SetPasswordInputChanged value)? inputChanged,
    TResult Function(SetPasswordLoading value)? loading,
    TResult Function(SetPasswordResult value)? result,
    required TResult orElse(),
  }) {
    if (inputChanged != null) {
      return inputChanged(this);
    }
    return orElse();
  }
}

abstract class SetPasswordInputChanged implements SetPasswordState {
  const factory SetPasswordInputChanged(
      {required final String password,
      required final String confirmPassword,
      required final bool showErrorMessages}) = _$SetPasswordInputChangedImpl;

  @override
  String get password;
  @override
  String get confirmPassword;
  @override
  bool get showErrorMessages;
  @override
  @JsonKey(ignore: true)
  _$$SetPasswordInputChangedImplCopyWith<_$SetPasswordInputChangedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SetPasswordLoadingImplCopyWith<$Res>
    implements $SetPasswordStateCopyWith<$Res> {
  factory _$$SetPasswordLoadingImplCopyWith(_$SetPasswordLoadingImpl value,
          $Res Function(_$SetPasswordLoadingImpl) then) =
      __$$SetPasswordLoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String password, String confirmPassword, bool showErrorMessages});
}

/// @nodoc
class __$$SetPasswordLoadingImplCopyWithImpl<$Res>
    extends _$SetPasswordStateCopyWithImpl<$Res, _$SetPasswordLoadingImpl>
    implements _$$SetPasswordLoadingImplCopyWith<$Res> {
  __$$SetPasswordLoadingImplCopyWithImpl(_$SetPasswordLoadingImpl _value,
      $Res Function(_$SetPasswordLoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? password = null,
    Object? confirmPassword = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_$SetPasswordLoadingImpl(
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      confirmPassword: null == confirmPassword
          ? _value.confirmPassword
          : confirmPassword // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$SetPasswordLoadingImpl implements SetPasswordLoading {
  const _$SetPasswordLoadingImpl(
      {required this.password,
      required this.confirmPassword,
      required this.showErrorMessages});

  @override
  final String password;
  @override
  final String confirmPassword;
  @override
  final bool showErrorMessages;

  @override
  String toString() {
    return 'SetPasswordState.loading(password: $password, confirmPassword: $confirmPassword, showErrorMessages: $showErrorMessages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetPasswordLoadingImpl &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.confirmPassword, confirmPassword) ||
                other.confirmPassword == confirmPassword) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, password, confirmPassword, showErrorMessages);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SetPasswordLoadingImplCopyWith<_$SetPasswordLoadingImpl> get copyWith =>
      __$$SetPasswordLoadingImplCopyWithImpl<_$SetPasswordLoadingImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String password, String confirmPassword, bool showErrorMessages)
        initial,
    required TResult Function(
            String password, String confirmPassword, bool showErrorMessages)
        inputChanged,
    required TResult Function(
            String password, String confirmPassword, bool showErrorMessages)
        loading,
    required TResult Function(Either<Failure, VerifyOtpEntity> result,
            String password, String confirmPassword, bool showErrorMessages)
        result,
  }) {
    return loading(password, confirmPassword, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String password, String confirmPassword, bool showErrorMessages)?
        initial,
    TResult? Function(
            String password, String confirmPassword, bool showErrorMessages)?
        inputChanged,
    TResult? Function(
            String password, String confirmPassword, bool showErrorMessages)?
        loading,
    TResult? Function(Either<Failure, VerifyOtpEntity> result, String password,
            String confirmPassword, bool showErrorMessages)?
        result,
  }) {
    return loading?.call(password, confirmPassword, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String password, String confirmPassword, bool showErrorMessages)?
        initial,
    TResult Function(
            String password, String confirmPassword, bool showErrorMessages)?
        inputChanged,
    TResult Function(
            String password, String confirmPassword, bool showErrorMessages)?
        loading,
    TResult Function(Either<Failure, VerifyOtpEntity> result, String password,
            String confirmPassword, bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(password, confirmPassword, showErrorMessages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SetPasswordInitial value) initial,
    required TResult Function(SetPasswordInputChanged value) inputChanged,
    required TResult Function(SetPasswordLoading value) loading,
    required TResult Function(SetPasswordResult value) result,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SetPasswordInitial value)? initial,
    TResult? Function(SetPasswordInputChanged value)? inputChanged,
    TResult? Function(SetPasswordLoading value)? loading,
    TResult? Function(SetPasswordResult value)? result,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SetPasswordInitial value)? initial,
    TResult Function(SetPasswordInputChanged value)? inputChanged,
    TResult Function(SetPasswordLoading value)? loading,
    TResult Function(SetPasswordResult value)? result,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class SetPasswordLoading implements SetPasswordState {
  const factory SetPasswordLoading(
      {required final String password,
      required final String confirmPassword,
      required final bool showErrorMessages}) = _$SetPasswordLoadingImpl;

  @override
  String get password;
  @override
  String get confirmPassword;
  @override
  bool get showErrorMessages;
  @override
  @JsonKey(ignore: true)
  _$$SetPasswordLoadingImplCopyWith<_$SetPasswordLoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SetPasswordResultImplCopyWith<$Res>
    implements $SetPasswordStateCopyWith<$Res> {
  factory _$$SetPasswordResultImplCopyWith(_$SetPasswordResultImpl value,
          $Res Function(_$SetPasswordResultImpl) then) =
      __$$SetPasswordResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Either<Failure, VerifyOtpEntity> result,
      String password,
      String confirmPassword,
      bool showErrorMessages});
}

/// @nodoc
class __$$SetPasswordResultImplCopyWithImpl<$Res>
    extends _$SetPasswordStateCopyWithImpl<$Res, _$SetPasswordResultImpl>
    implements _$$SetPasswordResultImplCopyWith<$Res> {
  __$$SetPasswordResultImplCopyWithImpl(_$SetPasswordResultImpl _value,
      $Res Function(_$SetPasswordResultImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? result = null,
    Object? password = null,
    Object? confirmPassword = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_$SetPasswordResultImpl(
      null == result
          ? _value.result
          : result // ignore: cast_nullable_to_non_nullable
              as Either<Failure, VerifyOtpEntity>,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      confirmPassword: null == confirmPassword
          ? _value.confirmPassword
          : confirmPassword // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$SetPasswordResultImpl implements SetPasswordResult {
  const _$SetPasswordResultImpl(this.result,
      {required this.password,
      required this.confirmPassword,
      required this.showErrorMessages});

  @override
  final Either<Failure, VerifyOtpEntity> result;
  @override
  final String password;
  @override
  final String confirmPassword;
  @override
  final bool showErrorMessages;

  @override
  String toString() {
    return 'SetPasswordState.result(result: $result, password: $password, confirmPassword: $confirmPassword, showErrorMessages: $showErrorMessages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetPasswordResultImpl &&
            (identical(other.result, result) || other.result == result) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.confirmPassword, confirmPassword) ||
                other.confirmPassword == confirmPassword) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, result, password, confirmPassword, showErrorMessages);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SetPasswordResultImplCopyWith<_$SetPasswordResultImpl> get copyWith =>
      __$$SetPasswordResultImplCopyWithImpl<_$SetPasswordResultImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String password, String confirmPassword, bool showErrorMessages)
        initial,
    required TResult Function(
            String password, String confirmPassword, bool showErrorMessages)
        inputChanged,
    required TResult Function(
            String password, String confirmPassword, bool showErrorMessages)
        loading,
    required TResult Function(Either<Failure, VerifyOtpEntity> result,
            String password, String confirmPassword, bool showErrorMessages)
        result,
  }) {
    return result(this.result, password, confirmPassword, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
            String password, String confirmPassword, bool showErrorMessages)?
        initial,
    TResult? Function(
            String password, String confirmPassword, bool showErrorMessages)?
        inputChanged,
    TResult? Function(
            String password, String confirmPassword, bool showErrorMessages)?
        loading,
    TResult? Function(Either<Failure, VerifyOtpEntity> result, String password,
            String confirmPassword, bool showErrorMessages)?
        result,
  }) {
    return result?.call(
        this.result, password, confirmPassword, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
            String password, String confirmPassword, bool showErrorMessages)?
        initial,
    TResult Function(
            String password, String confirmPassword, bool showErrorMessages)?
        inputChanged,
    TResult Function(
            String password, String confirmPassword, bool showErrorMessages)?
        loading,
    TResult Function(Either<Failure, VerifyOtpEntity> result, String password,
            String confirmPassword, bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) {
    if (result != null) {
      return result(this.result, password, confirmPassword, showErrorMessages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(SetPasswordInitial value) initial,
    required TResult Function(SetPasswordInputChanged value) inputChanged,
    required TResult Function(SetPasswordLoading value) loading,
    required TResult Function(SetPasswordResult value) result,
  }) {
    return result(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(SetPasswordInitial value)? initial,
    TResult? Function(SetPasswordInputChanged value)? inputChanged,
    TResult? Function(SetPasswordLoading value)? loading,
    TResult? Function(SetPasswordResult value)? result,
  }) {
    return result?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(SetPasswordInitial value)? initial,
    TResult Function(SetPasswordInputChanged value)? inputChanged,
    TResult Function(SetPasswordLoading value)? loading,
    TResult Function(SetPasswordResult value)? result,
    required TResult orElse(),
  }) {
    if (result != null) {
      return result(this);
    }
    return orElse();
  }
}

abstract class SetPasswordResult implements SetPasswordState {
  const factory SetPasswordResult(final Either<Failure, VerifyOtpEntity> result,
      {required final String password,
      required final String confirmPassword,
      required final bool showErrorMessages}) = _$SetPasswordResultImpl;

  Either<Failure, VerifyOtpEntity> get result;
  @override
  String get password;
  @override
  String get confirmPassword;
  @override
  bool get showErrorMessages;
  @override
  @JsonKey(ignore: true)
  _$$SetPasswordResultImplCopyWith<_$SetPasswordResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
