// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'verify_otp_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

VerifyOtpResponse _$VerifyOtpResponseFromJson(Map<String, dynamic> json) {
  return _VerifyOtpResponse.fromJson(json);
}

/// @nodoc
mixin _$VerifyOtpResponse {
  bool get success => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String? get passwordSetupToken => throw _privateConstructorUsedError;
  bool get requiresPasswordSetup => throw _privateConstructorUsedError;
  UserModel? get user => throw _privateConstructorUsedError;
  AuthTokensModel? get tokens => throw _privateConstructorUsedError;
  bool get isProfileComplete => throw _privateConstructorUsedError;
  List<String> get missingProfileItems => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $VerifyOtpResponseCopyWith<VerifyOtpResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VerifyOtpResponseCopyWith<$Res> {
  factory $VerifyOtpResponseCopyWith(
          VerifyOtpResponse value, $Res Function(VerifyOtpResponse) then) =
      _$VerifyOtpResponseCopyWithImpl<$Res, VerifyOtpResponse>;
  @useResult
  $Res call(
      {bool success,
      String message,
      String? passwordSetupToken,
      bool requiresPasswordSetup,
      UserModel? user,
      AuthTokensModel? tokens,
      bool isProfileComplete,
      List<String> missingProfileItems});

  $UserModelCopyWith<$Res>? get user;
  $AuthTokensModelCopyWith<$Res>? get tokens;
}

/// @nodoc
class _$VerifyOtpResponseCopyWithImpl<$Res, $Val extends VerifyOtpResponse>
    implements $VerifyOtpResponseCopyWith<$Res> {
  _$VerifyOtpResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = null,
    Object? passwordSetupToken = freezed,
    Object? requiresPasswordSetup = null,
    Object? user = freezed,
    Object? tokens = freezed,
    Object? isProfileComplete = null,
    Object? missingProfileItems = null,
  }) {
    return _then(_value.copyWith(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      passwordSetupToken: freezed == passwordSetupToken
          ? _value.passwordSetupToken
          : passwordSetupToken // ignore: cast_nullable_to_non_nullable
              as String?,
      requiresPasswordSetup: null == requiresPasswordSetup
          ? _value.requiresPasswordSetup
          : requiresPasswordSetup // ignore: cast_nullable_to_non_nullable
              as bool,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserModel?,
      tokens: freezed == tokens
          ? _value.tokens
          : tokens // ignore: cast_nullable_to_non_nullable
              as AuthTokensModel?,
      isProfileComplete: null == isProfileComplete
          ? _value.isProfileComplete
          : isProfileComplete // ignore: cast_nullable_to_non_nullable
              as bool,
      missingProfileItems: null == missingProfileItems
          ? _value.missingProfileItems
          : missingProfileItems // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $UserModelCopyWith<$Res>(_value.user!, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $AuthTokensModelCopyWith<$Res>? get tokens {
    if (_value.tokens == null) {
      return null;
    }

    return $AuthTokensModelCopyWith<$Res>(_value.tokens!, (value) {
      return _then(_value.copyWith(tokens: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$VerifyOtpResponseImplCopyWith<$Res>
    implements $VerifyOtpResponseCopyWith<$Res> {
  factory _$$VerifyOtpResponseImplCopyWith(_$VerifyOtpResponseImpl value,
          $Res Function(_$VerifyOtpResponseImpl) then) =
      __$$VerifyOtpResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool success,
      String message,
      String? passwordSetupToken,
      bool requiresPasswordSetup,
      UserModel? user,
      AuthTokensModel? tokens,
      bool isProfileComplete,
      List<String> missingProfileItems});

  @override
  $UserModelCopyWith<$Res>? get user;
  @override
  $AuthTokensModelCopyWith<$Res>? get tokens;
}

/// @nodoc
class __$$VerifyOtpResponseImplCopyWithImpl<$Res>
    extends _$VerifyOtpResponseCopyWithImpl<$Res, _$VerifyOtpResponseImpl>
    implements _$$VerifyOtpResponseImplCopyWith<$Res> {
  __$$VerifyOtpResponseImplCopyWithImpl(_$VerifyOtpResponseImpl _value,
      $Res Function(_$VerifyOtpResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = null,
    Object? passwordSetupToken = freezed,
    Object? requiresPasswordSetup = null,
    Object? user = freezed,
    Object? tokens = freezed,
    Object? isProfileComplete = null,
    Object? missingProfileItems = null,
  }) {
    return _then(_$VerifyOtpResponseImpl(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      passwordSetupToken: freezed == passwordSetupToken
          ? _value.passwordSetupToken
          : passwordSetupToken // ignore: cast_nullable_to_non_nullable
              as String?,
      requiresPasswordSetup: null == requiresPasswordSetup
          ? _value.requiresPasswordSetup
          : requiresPasswordSetup // ignore: cast_nullable_to_non_nullable
              as bool,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserModel?,
      tokens: freezed == tokens
          ? _value.tokens
          : tokens // ignore: cast_nullable_to_non_nullable
              as AuthTokensModel?,
      isProfileComplete: null == isProfileComplete
          ? _value.isProfileComplete
          : isProfileComplete // ignore: cast_nullable_to_non_nullable
              as bool,
      missingProfileItems: null == missingProfileItems
          ? _value._missingProfileItems
          : missingProfileItems // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VerifyOtpResponseImpl implements _VerifyOtpResponse {
  const _$VerifyOtpResponseImpl(
      {required this.success,
      required this.message,
      this.passwordSetupToken,
      this.requiresPasswordSetup = false,
      this.user,
      this.tokens,
      this.isProfileComplete = false,
      final List<String> missingProfileItems = const <String>[]})
      : _missingProfileItems = missingProfileItems;

  factory _$VerifyOtpResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$VerifyOtpResponseImplFromJson(json);

  @override
  final bool success;
  @override
  final String message;
  @override
  final String? passwordSetupToken;
  @override
  @JsonKey()
  final bool requiresPasswordSetup;
  @override
  final UserModel? user;
  @override
  final AuthTokensModel? tokens;
  @override
  @JsonKey()
  final bool isProfileComplete;
  final List<String> _missingProfileItems;
  @override
  @JsonKey()
  List<String> get missingProfileItems {
    if (_missingProfileItems is EqualUnmodifiableListView)
      return _missingProfileItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_missingProfileItems);
  }

  @override
  String toString() {
    return 'VerifyOtpResponse(success: $success, message: $message, passwordSetupToken: $passwordSetupToken, requiresPasswordSetup: $requiresPasswordSetup, user: $user, tokens: $tokens, isProfileComplete: $isProfileComplete, missingProfileItems: $missingProfileItems)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyOtpResponseImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.passwordSetupToken, passwordSetupToken) ||
                other.passwordSetupToken == passwordSetupToken) &&
            (identical(other.requiresPasswordSetup, requiresPasswordSetup) ||
                other.requiresPasswordSetup == requiresPasswordSetup) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.tokens, tokens) || other.tokens == tokens) &&
            (identical(other.isProfileComplete, isProfileComplete) ||
                other.isProfileComplete == isProfileComplete) &&
            const DeepCollectionEquality()
                .equals(other._missingProfileItems, _missingProfileItems));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      success,
      message,
      passwordSetupToken,
      requiresPasswordSetup,
      user,
      tokens,
      isProfileComplete,
      const DeepCollectionEquality().hash(_missingProfileItems));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyOtpResponseImplCopyWith<_$VerifyOtpResponseImpl> get copyWith =>
      __$$VerifyOtpResponseImplCopyWithImpl<_$VerifyOtpResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VerifyOtpResponseImplToJson(
      this,
    );
  }
}

abstract class _VerifyOtpResponse implements VerifyOtpResponse {
  const factory _VerifyOtpResponse(
      {required final bool success,
      required final String message,
      final String? passwordSetupToken,
      final bool requiresPasswordSetup,
      final UserModel? user,
      final AuthTokensModel? tokens,
      final bool isProfileComplete,
      final List<String> missingProfileItems}) = _$VerifyOtpResponseImpl;

  factory _VerifyOtpResponse.fromJson(Map<String, dynamic> json) =
      _$VerifyOtpResponseImpl.fromJson;

  @override
  bool get success;
  @override
  String get message;
  @override
  String? get passwordSetupToken;
  @override
  bool get requiresPasswordSetup;
  @override
  UserModel? get user;
  @override
  AuthTokensModel? get tokens;
  @override
  bool get isProfileComplete;
  @override
  List<String> get missingProfileItems;
  @override
  @JsonKey(ignore: true)
  _$$VerifyOtpResponseImplCopyWith<_$VerifyOtpResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
