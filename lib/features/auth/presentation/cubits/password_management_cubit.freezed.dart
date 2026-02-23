// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'password_management_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$PasswordManagementState {
  String get email => throw _privateConstructorUsedError;
  String get resetCode => throw _privateConstructorUsedError;
  String get currentPassword => throw _privateConstructorUsedError;
  String get newPassword => throw _privateConstructorUsedError;
  String get confirmPassword => throw _privateConstructorUsedError;
  bool get showErrorMessages => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)
        initial,
    required TResult Function(
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)
        inputChanged,
    required TResult Function(
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)
        loading,
    required TResult Function(
            Either<Failure, Unit> result,
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)
        result,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        initial,
    TResult? Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        inputChanged,
    TResult? Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        loading,
    TResult? Function(
            Either<Failure, Unit> result,
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)?
        result,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        initial,
    TResult Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        inputChanged,
    TResult Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        loading,
    TResult Function(
            Either<Failure, Unit> result,
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PasswordManagementInitial value) initial,
    required TResult Function(PasswordManagementInputChanged value)
        inputChanged,
    required TResult Function(PasswordManagementLoading value) loading,
    required TResult Function(PasswordManagementResult value) result,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PasswordManagementInitial value)? initial,
    TResult? Function(PasswordManagementInputChanged value)? inputChanged,
    TResult? Function(PasswordManagementLoading value)? loading,
    TResult? Function(PasswordManagementResult value)? result,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PasswordManagementInitial value)? initial,
    TResult Function(PasswordManagementInputChanged value)? inputChanged,
    TResult Function(PasswordManagementLoading value)? loading,
    TResult Function(PasswordManagementResult value)? result,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $PasswordManagementStateCopyWith<PasswordManagementState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PasswordManagementStateCopyWith<$Res> {
  factory $PasswordManagementStateCopyWith(PasswordManagementState value,
          $Res Function(PasswordManagementState) then) =
      _$PasswordManagementStateCopyWithImpl<$Res, PasswordManagementState>;
  @useResult
  $Res call(
      {String email,
      String resetCode,
      String currentPassword,
      String newPassword,
      String confirmPassword,
      bool showErrorMessages});
}

/// @nodoc
class _$PasswordManagementStateCopyWithImpl<$Res,
        $Val extends PasswordManagementState>
    implements $PasswordManagementStateCopyWith<$Res> {
  _$PasswordManagementStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? resetCode = null,
    Object? currentPassword = null,
    Object? newPassword = null,
    Object? confirmPassword = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_value.copyWith(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      resetCode: null == resetCode
          ? _value.resetCode
          : resetCode // ignore: cast_nullable_to_non_nullable
              as String,
      currentPassword: null == currentPassword
          ? _value.currentPassword
          : currentPassword // ignore: cast_nullable_to_non_nullable
              as String,
      newPassword: null == newPassword
          ? _value.newPassword
          : newPassword // ignore: cast_nullable_to_non_nullable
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
abstract class _$$PasswordManagementInitialImplCopyWith<$Res>
    implements $PasswordManagementStateCopyWith<$Res> {
  factory _$$PasswordManagementInitialImplCopyWith(
          _$PasswordManagementInitialImpl value,
          $Res Function(_$PasswordManagementInitialImpl) then) =
      __$$PasswordManagementInitialImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String email,
      String resetCode,
      String currentPassword,
      String newPassword,
      String confirmPassword,
      bool showErrorMessages});
}

/// @nodoc
class __$$PasswordManagementInitialImplCopyWithImpl<$Res>
    extends _$PasswordManagementStateCopyWithImpl<$Res,
        _$PasswordManagementInitialImpl>
    implements _$$PasswordManagementInitialImplCopyWith<$Res> {
  __$$PasswordManagementInitialImplCopyWithImpl(
      _$PasswordManagementInitialImpl _value,
      $Res Function(_$PasswordManagementInitialImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? resetCode = null,
    Object? currentPassword = null,
    Object? newPassword = null,
    Object? confirmPassword = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_$PasswordManagementInitialImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      resetCode: null == resetCode
          ? _value.resetCode
          : resetCode // ignore: cast_nullable_to_non_nullable
              as String,
      currentPassword: null == currentPassword
          ? _value.currentPassword
          : currentPassword // ignore: cast_nullable_to_non_nullable
              as String,
      newPassword: null == newPassword
          ? _value.newPassword
          : newPassword // ignore: cast_nullable_to_non_nullable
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

class _$PasswordManagementInitialImpl implements PasswordManagementInitial {
  const _$PasswordManagementInitialImpl(
      {this.email = '',
      this.resetCode = '',
      this.currentPassword = '',
      this.newPassword = '',
      this.confirmPassword = '',
      this.showErrorMessages = false});

  @override
  @JsonKey()
  final String email;
  @override
  @JsonKey()
  final String resetCode;
  @override
  @JsonKey()
  final String currentPassword;
  @override
  @JsonKey()
  final String newPassword;
  @override
  @JsonKey()
  final String confirmPassword;
  @override
  @JsonKey()
  final bool showErrorMessages;

  @override
  String toString() {
    return 'PasswordManagementState.initial(email: $email, resetCode: $resetCode, currentPassword: $currentPassword, newPassword: $newPassword, confirmPassword: $confirmPassword, showErrorMessages: $showErrorMessages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PasswordManagementInitialImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.resetCode, resetCode) ||
                other.resetCode == resetCode) &&
            (identical(other.currentPassword, currentPassword) ||
                other.currentPassword == currentPassword) &&
            (identical(other.newPassword, newPassword) ||
                other.newPassword == newPassword) &&
            (identical(other.confirmPassword, confirmPassword) ||
                other.confirmPassword == confirmPassword) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email, resetCode,
      currentPassword, newPassword, confirmPassword, showErrorMessages);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PasswordManagementInitialImplCopyWith<_$PasswordManagementInitialImpl>
      get copyWith => __$$PasswordManagementInitialImplCopyWithImpl<
          _$PasswordManagementInitialImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)
        initial,
    required TResult Function(
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)
        inputChanged,
    required TResult Function(
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)
        loading,
    required TResult Function(
            Either<Failure, Unit> result,
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)
        result,
  }) {
    return initial(email, resetCode, currentPassword, newPassword,
        confirmPassword, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        initial,
    TResult? Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        inputChanged,
    TResult? Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        loading,
    TResult? Function(
            Either<Failure, Unit> result,
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)?
        result,
  }) {
    return initial?.call(email, resetCode, currentPassword, newPassword,
        confirmPassword, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        initial,
    TResult Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        inputChanged,
    TResult Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        loading,
    TResult Function(
            Either<Failure, Unit> result,
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(email, resetCode, currentPassword, newPassword,
          confirmPassword, showErrorMessages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PasswordManagementInitial value) initial,
    required TResult Function(PasswordManagementInputChanged value)
        inputChanged,
    required TResult Function(PasswordManagementLoading value) loading,
    required TResult Function(PasswordManagementResult value) result,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PasswordManagementInitial value)? initial,
    TResult? Function(PasswordManagementInputChanged value)? inputChanged,
    TResult? Function(PasswordManagementLoading value)? loading,
    TResult? Function(PasswordManagementResult value)? result,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PasswordManagementInitial value)? initial,
    TResult Function(PasswordManagementInputChanged value)? inputChanged,
    TResult Function(PasswordManagementLoading value)? loading,
    TResult Function(PasswordManagementResult value)? result,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class PasswordManagementInitial implements PasswordManagementState {
  const factory PasswordManagementInitial(
      {final String email,
      final String resetCode,
      final String currentPassword,
      final String newPassword,
      final String confirmPassword,
      final bool showErrorMessages}) = _$PasswordManagementInitialImpl;

  @override
  String get email;
  @override
  String get resetCode;
  @override
  String get currentPassword;
  @override
  String get newPassword;
  @override
  String get confirmPassword;
  @override
  bool get showErrorMessages;
  @override
  @JsonKey(ignore: true)
  _$$PasswordManagementInitialImplCopyWith<_$PasswordManagementInitialImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PasswordManagementInputChangedImplCopyWith<$Res>
    implements $PasswordManagementStateCopyWith<$Res> {
  factory _$$PasswordManagementInputChangedImplCopyWith(
          _$PasswordManagementInputChangedImpl value,
          $Res Function(_$PasswordManagementInputChangedImpl) then) =
      __$$PasswordManagementInputChangedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String email,
      String resetCode,
      String currentPassword,
      String newPassword,
      String confirmPassword,
      bool showErrorMessages});
}

/// @nodoc
class __$$PasswordManagementInputChangedImplCopyWithImpl<$Res>
    extends _$PasswordManagementStateCopyWithImpl<$Res,
        _$PasswordManagementInputChangedImpl>
    implements _$$PasswordManagementInputChangedImplCopyWith<$Res> {
  __$$PasswordManagementInputChangedImplCopyWithImpl(
      _$PasswordManagementInputChangedImpl _value,
      $Res Function(_$PasswordManagementInputChangedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? resetCode = null,
    Object? currentPassword = null,
    Object? newPassword = null,
    Object? confirmPassword = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_$PasswordManagementInputChangedImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      resetCode: null == resetCode
          ? _value.resetCode
          : resetCode // ignore: cast_nullable_to_non_nullable
              as String,
      currentPassword: null == currentPassword
          ? _value.currentPassword
          : currentPassword // ignore: cast_nullable_to_non_nullable
              as String,
      newPassword: null == newPassword
          ? _value.newPassword
          : newPassword // ignore: cast_nullable_to_non_nullable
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

class _$PasswordManagementInputChangedImpl
    implements PasswordManagementInputChanged {
  const _$PasswordManagementInputChangedImpl(
      {required this.email,
      required this.resetCode,
      required this.currentPassword,
      required this.newPassword,
      required this.confirmPassword,
      required this.showErrorMessages});

  @override
  final String email;
  @override
  final String resetCode;
  @override
  final String currentPassword;
  @override
  final String newPassword;
  @override
  final String confirmPassword;
  @override
  final bool showErrorMessages;

  @override
  String toString() {
    return 'PasswordManagementState.inputChanged(email: $email, resetCode: $resetCode, currentPassword: $currentPassword, newPassword: $newPassword, confirmPassword: $confirmPassword, showErrorMessages: $showErrorMessages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PasswordManagementInputChangedImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.resetCode, resetCode) ||
                other.resetCode == resetCode) &&
            (identical(other.currentPassword, currentPassword) ||
                other.currentPassword == currentPassword) &&
            (identical(other.newPassword, newPassword) ||
                other.newPassword == newPassword) &&
            (identical(other.confirmPassword, confirmPassword) ||
                other.confirmPassword == confirmPassword) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email, resetCode,
      currentPassword, newPassword, confirmPassword, showErrorMessages);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PasswordManagementInputChangedImplCopyWith<
          _$PasswordManagementInputChangedImpl>
      get copyWith => __$$PasswordManagementInputChangedImplCopyWithImpl<
          _$PasswordManagementInputChangedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)
        initial,
    required TResult Function(
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)
        inputChanged,
    required TResult Function(
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)
        loading,
    required TResult Function(
            Either<Failure, Unit> result,
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)
        result,
  }) {
    return inputChanged(email, resetCode, currentPassword, newPassword,
        confirmPassword, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        initial,
    TResult? Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        inputChanged,
    TResult? Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        loading,
    TResult? Function(
            Either<Failure, Unit> result,
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)?
        result,
  }) {
    return inputChanged?.call(email, resetCode, currentPassword, newPassword,
        confirmPassword, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        initial,
    TResult Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        inputChanged,
    TResult Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        loading,
    TResult Function(
            Either<Failure, Unit> result,
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) {
    if (inputChanged != null) {
      return inputChanged(email, resetCode, currentPassword, newPassword,
          confirmPassword, showErrorMessages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PasswordManagementInitial value) initial,
    required TResult Function(PasswordManagementInputChanged value)
        inputChanged,
    required TResult Function(PasswordManagementLoading value) loading,
    required TResult Function(PasswordManagementResult value) result,
  }) {
    return inputChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PasswordManagementInitial value)? initial,
    TResult? Function(PasswordManagementInputChanged value)? inputChanged,
    TResult? Function(PasswordManagementLoading value)? loading,
    TResult? Function(PasswordManagementResult value)? result,
  }) {
    return inputChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PasswordManagementInitial value)? initial,
    TResult Function(PasswordManagementInputChanged value)? inputChanged,
    TResult Function(PasswordManagementLoading value)? loading,
    TResult Function(PasswordManagementResult value)? result,
    required TResult orElse(),
  }) {
    if (inputChanged != null) {
      return inputChanged(this);
    }
    return orElse();
  }
}

abstract class PasswordManagementInputChanged
    implements PasswordManagementState {
  const factory PasswordManagementInputChanged(
          {required final String email,
          required final String resetCode,
          required final String currentPassword,
          required final String newPassword,
          required final String confirmPassword,
          required final bool showErrorMessages}) =
      _$PasswordManagementInputChangedImpl;

  @override
  String get email;
  @override
  String get resetCode;
  @override
  String get currentPassword;
  @override
  String get newPassword;
  @override
  String get confirmPassword;
  @override
  bool get showErrorMessages;
  @override
  @JsonKey(ignore: true)
  _$$PasswordManagementInputChangedImplCopyWith<
          _$PasswordManagementInputChangedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PasswordManagementLoadingImplCopyWith<$Res>
    implements $PasswordManagementStateCopyWith<$Res> {
  factory _$$PasswordManagementLoadingImplCopyWith(
          _$PasswordManagementLoadingImpl value,
          $Res Function(_$PasswordManagementLoadingImpl) then) =
      __$$PasswordManagementLoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String email,
      String resetCode,
      String currentPassword,
      String newPassword,
      String confirmPassword,
      bool showErrorMessages});
}

/// @nodoc
class __$$PasswordManagementLoadingImplCopyWithImpl<$Res>
    extends _$PasswordManagementStateCopyWithImpl<$Res,
        _$PasswordManagementLoadingImpl>
    implements _$$PasswordManagementLoadingImplCopyWith<$Res> {
  __$$PasswordManagementLoadingImplCopyWithImpl(
      _$PasswordManagementLoadingImpl _value,
      $Res Function(_$PasswordManagementLoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? resetCode = null,
    Object? currentPassword = null,
    Object? newPassword = null,
    Object? confirmPassword = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_$PasswordManagementLoadingImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      resetCode: null == resetCode
          ? _value.resetCode
          : resetCode // ignore: cast_nullable_to_non_nullable
              as String,
      currentPassword: null == currentPassword
          ? _value.currentPassword
          : currentPassword // ignore: cast_nullable_to_non_nullable
              as String,
      newPassword: null == newPassword
          ? _value.newPassword
          : newPassword // ignore: cast_nullable_to_non_nullable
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

class _$PasswordManagementLoadingImpl implements PasswordManagementLoading {
  const _$PasswordManagementLoadingImpl(
      {required this.email,
      required this.resetCode,
      required this.currentPassword,
      required this.newPassword,
      required this.confirmPassword,
      required this.showErrorMessages});

  @override
  final String email;
  @override
  final String resetCode;
  @override
  final String currentPassword;
  @override
  final String newPassword;
  @override
  final String confirmPassword;
  @override
  final bool showErrorMessages;

  @override
  String toString() {
    return 'PasswordManagementState.loading(email: $email, resetCode: $resetCode, currentPassword: $currentPassword, newPassword: $newPassword, confirmPassword: $confirmPassword, showErrorMessages: $showErrorMessages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PasswordManagementLoadingImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.resetCode, resetCode) ||
                other.resetCode == resetCode) &&
            (identical(other.currentPassword, currentPassword) ||
                other.currentPassword == currentPassword) &&
            (identical(other.newPassword, newPassword) ||
                other.newPassword == newPassword) &&
            (identical(other.confirmPassword, confirmPassword) ||
                other.confirmPassword == confirmPassword) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email, resetCode,
      currentPassword, newPassword, confirmPassword, showErrorMessages);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PasswordManagementLoadingImplCopyWith<_$PasswordManagementLoadingImpl>
      get copyWith => __$$PasswordManagementLoadingImplCopyWithImpl<
          _$PasswordManagementLoadingImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)
        initial,
    required TResult Function(
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)
        inputChanged,
    required TResult Function(
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)
        loading,
    required TResult Function(
            Either<Failure, Unit> result,
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)
        result,
  }) {
    return loading(email, resetCode, currentPassword, newPassword,
        confirmPassword, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        initial,
    TResult? Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        inputChanged,
    TResult? Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        loading,
    TResult? Function(
            Either<Failure, Unit> result,
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)?
        result,
  }) {
    return loading?.call(email, resetCode, currentPassword, newPassword,
        confirmPassword, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        initial,
    TResult Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        inputChanged,
    TResult Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        loading,
    TResult Function(
            Either<Failure, Unit> result,
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(email, resetCode, currentPassword, newPassword,
          confirmPassword, showErrorMessages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PasswordManagementInitial value) initial,
    required TResult Function(PasswordManagementInputChanged value)
        inputChanged,
    required TResult Function(PasswordManagementLoading value) loading,
    required TResult Function(PasswordManagementResult value) result,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PasswordManagementInitial value)? initial,
    TResult? Function(PasswordManagementInputChanged value)? inputChanged,
    TResult? Function(PasswordManagementLoading value)? loading,
    TResult? Function(PasswordManagementResult value)? result,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PasswordManagementInitial value)? initial,
    TResult Function(PasswordManagementInputChanged value)? inputChanged,
    TResult Function(PasswordManagementLoading value)? loading,
    TResult Function(PasswordManagementResult value)? result,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class PasswordManagementLoading implements PasswordManagementState {
  const factory PasswordManagementLoading(
      {required final String email,
      required final String resetCode,
      required final String currentPassword,
      required final String newPassword,
      required final String confirmPassword,
      required final bool showErrorMessages}) = _$PasswordManagementLoadingImpl;

  @override
  String get email;
  @override
  String get resetCode;
  @override
  String get currentPassword;
  @override
  String get newPassword;
  @override
  String get confirmPassword;
  @override
  bool get showErrorMessages;
  @override
  @JsonKey(ignore: true)
  _$$PasswordManagementLoadingImplCopyWith<_$PasswordManagementLoadingImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PasswordManagementResultImplCopyWith<$Res>
    implements $PasswordManagementStateCopyWith<$Res> {
  factory _$$PasswordManagementResultImplCopyWith(
          _$PasswordManagementResultImpl value,
          $Res Function(_$PasswordManagementResultImpl) then) =
      __$$PasswordManagementResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Either<Failure, Unit> result,
      String email,
      String resetCode,
      String currentPassword,
      String newPassword,
      String confirmPassword,
      bool showErrorMessages});
}

/// @nodoc
class __$$PasswordManagementResultImplCopyWithImpl<$Res>
    extends _$PasswordManagementStateCopyWithImpl<$Res,
        _$PasswordManagementResultImpl>
    implements _$$PasswordManagementResultImplCopyWith<$Res> {
  __$$PasswordManagementResultImplCopyWithImpl(
      _$PasswordManagementResultImpl _value,
      $Res Function(_$PasswordManagementResultImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? result = null,
    Object? email = null,
    Object? resetCode = null,
    Object? currentPassword = null,
    Object? newPassword = null,
    Object? confirmPassword = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_$PasswordManagementResultImpl(
      null == result
          ? _value.result
          : result // ignore: cast_nullable_to_non_nullable
              as Either<Failure, Unit>,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      resetCode: null == resetCode
          ? _value.resetCode
          : resetCode // ignore: cast_nullable_to_non_nullable
              as String,
      currentPassword: null == currentPassword
          ? _value.currentPassword
          : currentPassword // ignore: cast_nullable_to_non_nullable
              as String,
      newPassword: null == newPassword
          ? _value.newPassword
          : newPassword // ignore: cast_nullable_to_non_nullable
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

class _$PasswordManagementResultImpl implements PasswordManagementResult {
  const _$PasswordManagementResultImpl(this.result,
      {required this.email,
      required this.resetCode,
      required this.currentPassword,
      required this.newPassword,
      required this.confirmPassword,
      required this.showErrorMessages});

  @override
  final Either<Failure, Unit> result;
  @override
  final String email;
  @override
  final String resetCode;
  @override
  final String currentPassword;
  @override
  final String newPassword;
  @override
  final String confirmPassword;
  @override
  final bool showErrorMessages;

  @override
  String toString() {
    return 'PasswordManagementState.result(result: $result, email: $email, resetCode: $resetCode, currentPassword: $currentPassword, newPassword: $newPassword, confirmPassword: $confirmPassword, showErrorMessages: $showErrorMessages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PasswordManagementResultImpl &&
            (identical(other.result, result) || other.result == result) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.resetCode, resetCode) ||
                other.resetCode == resetCode) &&
            (identical(other.currentPassword, currentPassword) ||
                other.currentPassword == currentPassword) &&
            (identical(other.newPassword, newPassword) ||
                other.newPassword == newPassword) &&
            (identical(other.confirmPassword, confirmPassword) ||
                other.confirmPassword == confirmPassword) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages));
  }

  @override
  int get hashCode => Object.hash(runtimeType, result, email, resetCode,
      currentPassword, newPassword, confirmPassword, showErrorMessages);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PasswordManagementResultImplCopyWith<_$PasswordManagementResultImpl>
      get copyWith => __$$PasswordManagementResultImplCopyWithImpl<
          _$PasswordManagementResultImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)
        initial,
    required TResult Function(
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)
        inputChanged,
    required TResult Function(
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)
        loading,
    required TResult Function(
            Either<Failure, Unit> result,
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)
        result,
  }) {
    return result(this.result, email, resetCode, currentPassword, newPassword,
        confirmPassword, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        initial,
    TResult? Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        inputChanged,
    TResult? Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        loading,
    TResult? Function(
            Either<Failure, Unit> result,
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)?
        result,
  }) {
    return result?.call(this.result, email, resetCode, currentPassword,
        newPassword, confirmPassword, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        initial,
    TResult Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        inputChanged,
    TResult Function(String email, String resetCode, String currentPassword,
            String newPassword, String confirmPassword, bool showErrorMessages)?
        loading,
    TResult Function(
            Either<Failure, Unit> result,
            String email,
            String resetCode,
            String currentPassword,
            String newPassword,
            String confirmPassword,
            bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) {
    if (result != null) {
      return result(this.result, email, resetCode, currentPassword, newPassword,
          confirmPassword, showErrorMessages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(PasswordManagementInitial value) initial,
    required TResult Function(PasswordManagementInputChanged value)
        inputChanged,
    required TResult Function(PasswordManagementLoading value) loading,
    required TResult Function(PasswordManagementResult value) result,
  }) {
    return result(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(PasswordManagementInitial value)? initial,
    TResult? Function(PasswordManagementInputChanged value)? inputChanged,
    TResult? Function(PasswordManagementLoading value)? loading,
    TResult? Function(PasswordManagementResult value)? result,
  }) {
    return result?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(PasswordManagementInitial value)? initial,
    TResult Function(PasswordManagementInputChanged value)? inputChanged,
    TResult Function(PasswordManagementLoading value)? loading,
    TResult Function(PasswordManagementResult value)? result,
    required TResult orElse(),
  }) {
    if (result != null) {
      return result(this);
    }
    return orElse();
  }
}

abstract class PasswordManagementResult implements PasswordManagementState {
  const factory PasswordManagementResult(final Either<Failure, Unit> result,
      {required final String email,
      required final String resetCode,
      required final String currentPassword,
      required final String newPassword,
      required final String confirmPassword,
      required final bool showErrorMessages}) = _$PasswordManagementResultImpl;

  Either<Failure, Unit> get result;
  @override
  String get email;
  @override
  String get resetCode;
  @override
  String get currentPassword;
  @override
  String get newPassword;
  @override
  String get confirmPassword;
  @override
  bool get showErrorMessages;
  @override
  @JsonKey(ignore: true)
  _$$PasswordManagementResultImplCopyWith<_$PasswordManagementResultImpl>
      get copyWith => throw _privateConstructorUsedError;
}
