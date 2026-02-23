// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LoginResponse _$LoginResponseFromJson(Map<String, dynamic> json) {
  return _LoginResponse.fromJson(json);
}

/// @nodoc
mixin _$LoginResponse {
  /// User data (null if 2FA is required).
  UserModel? get user => throw _privateConstructorUsedError;

  /// Auth tokens (null if 2FA is required).
  AuthTokensModel? get tokens => throw _privateConstructorUsedError;

  /// Response message.
  String? get message => throw _privateConstructorUsedError;

  /// Whether 2FA verification is required.
  bool get requires2FA => throw _privateConstructorUsedError;

  /// Temporary token for 2FA verification (only present when requires2FA is true).
  String? get twoFactorToken => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LoginResponseCopyWith<LoginResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginResponseCopyWith<$Res> {
  factory $LoginResponseCopyWith(
          LoginResponse value, $Res Function(LoginResponse) then) =
      _$LoginResponseCopyWithImpl<$Res, LoginResponse>;
  @useResult
  $Res call(
      {UserModel? user,
      AuthTokensModel? tokens,
      String? message,
      bool requires2FA,
      String? twoFactorToken});

  $UserModelCopyWith<$Res>? get user;
  $AuthTokensModelCopyWith<$Res>? get tokens;
}

/// @nodoc
class _$LoginResponseCopyWithImpl<$Res, $Val extends LoginResponse>
    implements $LoginResponseCopyWith<$Res> {
  _$LoginResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = freezed,
    Object? tokens = freezed,
    Object? message = freezed,
    Object? requires2FA = null,
    Object? twoFactorToken = freezed,
  }) {
    return _then(_value.copyWith(
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserModel?,
      tokens: freezed == tokens
          ? _value.tokens
          : tokens // ignore: cast_nullable_to_non_nullable
              as AuthTokensModel?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      requires2FA: null == requires2FA
          ? _value.requires2FA
          : requires2FA // ignore: cast_nullable_to_non_nullable
              as bool,
      twoFactorToken: freezed == twoFactorToken
          ? _value.twoFactorToken
          : twoFactorToken // ignore: cast_nullable_to_non_nullable
              as String?,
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
abstract class _$$LoginResponseImplCopyWith<$Res>
    implements $LoginResponseCopyWith<$Res> {
  factory _$$LoginResponseImplCopyWith(
          _$LoginResponseImpl value, $Res Function(_$LoginResponseImpl) then) =
      __$$LoginResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {UserModel? user,
      AuthTokensModel? tokens,
      String? message,
      bool requires2FA,
      String? twoFactorToken});

  @override
  $UserModelCopyWith<$Res>? get user;
  @override
  $AuthTokensModelCopyWith<$Res>? get tokens;
}

/// @nodoc
class __$$LoginResponseImplCopyWithImpl<$Res>
    extends _$LoginResponseCopyWithImpl<$Res, _$LoginResponseImpl>
    implements _$$LoginResponseImplCopyWith<$Res> {
  __$$LoginResponseImplCopyWithImpl(
      _$LoginResponseImpl _value, $Res Function(_$LoginResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = freezed,
    Object? tokens = freezed,
    Object? message = freezed,
    Object? requires2FA = null,
    Object? twoFactorToken = freezed,
  }) {
    return _then(_$LoginResponseImpl(
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserModel?,
      tokens: freezed == tokens
          ? _value.tokens
          : tokens // ignore: cast_nullable_to_non_nullable
              as AuthTokensModel?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      requires2FA: null == requires2FA
          ? _value.requires2FA
          : requires2FA // ignore: cast_nullable_to_non_nullable
              as bool,
      twoFactorToken: freezed == twoFactorToken
          ? _value.twoFactorToken
          : twoFactorToken // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LoginResponseImpl implements _LoginResponse {
  const _$LoginResponseImpl(
      {this.user,
      this.tokens,
      this.message,
      this.requires2FA = false,
      this.twoFactorToken});

  factory _$LoginResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginResponseImplFromJson(json);

  /// User data (null if 2FA is required).
  @override
  final UserModel? user;

  /// Auth tokens (null if 2FA is required).
  @override
  final AuthTokensModel? tokens;

  /// Response message.
  @override
  final String? message;

  /// Whether 2FA verification is required.
  @override
  @JsonKey()
  final bool requires2FA;

  /// Temporary token for 2FA verification (only present when requires2FA is true).
  @override
  final String? twoFactorToken;

  @override
  String toString() {
    return 'LoginResponse(user: $user, tokens: $tokens, message: $message, requires2FA: $requires2FA, twoFactorToken: $twoFactorToken)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginResponseImpl &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.tokens, tokens) || other.tokens == tokens) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.requires2FA, requires2FA) ||
                other.requires2FA == requires2FA) &&
            (identical(other.twoFactorToken, twoFactorToken) ||
                other.twoFactorToken == twoFactorToken));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, user, tokens, message, requires2FA, twoFactorToken);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginResponseImplCopyWith<_$LoginResponseImpl> get copyWith =>
      __$$LoginResponseImplCopyWithImpl<_$LoginResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginResponseImplToJson(
      this,
    );
  }
}

abstract class _LoginResponse implements LoginResponse {
  const factory _LoginResponse(
      {final UserModel? user,
      final AuthTokensModel? tokens,
      final String? message,
      final bool requires2FA,
      final String? twoFactorToken}) = _$LoginResponseImpl;

  factory _LoginResponse.fromJson(Map<String, dynamic> json) =
      _$LoginResponseImpl.fromJson;

  @override

  /// User data (null if 2FA is required).
  UserModel? get user;
  @override

  /// Auth tokens (null if 2FA is required).
  AuthTokensModel? get tokens;
  @override

  /// Response message.
  String? get message;
  @override

  /// Whether 2FA verification is required.
  bool get requires2FA;
  @override

  /// Temporary token for 2FA verification (only present when requires2FA is true).
  String? get twoFactorToken;
  @override
  @JsonKey(ignore: true)
  _$$LoginResponseImplCopyWith<_$LoginResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Verify2FAResponse _$Verify2FAResponseFromJson(Map<String, dynamic> json) {
  return _Verify2FAResponse.fromJson(json);
}

/// @nodoc
mixin _$Verify2FAResponse {
  UserModel get user => throw _privateConstructorUsedError;
  AuthTokensModel get tokens => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $Verify2FAResponseCopyWith<Verify2FAResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $Verify2FAResponseCopyWith<$Res> {
  factory $Verify2FAResponseCopyWith(
          Verify2FAResponse value, $Res Function(Verify2FAResponse) then) =
      _$Verify2FAResponseCopyWithImpl<$Res, Verify2FAResponse>;
  @useResult
  $Res call({UserModel user, AuthTokensModel tokens, String? message});

  $UserModelCopyWith<$Res> get user;
  $AuthTokensModelCopyWith<$Res> get tokens;
}

/// @nodoc
class _$Verify2FAResponseCopyWithImpl<$Res, $Val extends Verify2FAResponse>
    implements $Verify2FAResponseCopyWith<$Res> {
  _$Verify2FAResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? tokens = null,
    Object? message = freezed,
  }) {
    return _then(_value.copyWith(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserModel,
      tokens: null == tokens
          ? _value.tokens
          : tokens // ignore: cast_nullable_to_non_nullable
              as AuthTokensModel,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<$Res> get user {
    return $UserModelCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $AuthTokensModelCopyWith<$Res> get tokens {
    return $AuthTokensModelCopyWith<$Res>(_value.tokens, (value) {
      return _then(_value.copyWith(tokens: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$Verify2FAResponseImplCopyWith<$Res>
    implements $Verify2FAResponseCopyWith<$Res> {
  factory _$$Verify2FAResponseImplCopyWith(_$Verify2FAResponseImpl value,
          $Res Function(_$Verify2FAResponseImpl) then) =
      __$$Verify2FAResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({UserModel user, AuthTokensModel tokens, String? message});

  @override
  $UserModelCopyWith<$Res> get user;
  @override
  $AuthTokensModelCopyWith<$Res> get tokens;
}

/// @nodoc
class __$$Verify2FAResponseImplCopyWithImpl<$Res>
    extends _$Verify2FAResponseCopyWithImpl<$Res, _$Verify2FAResponseImpl>
    implements _$$Verify2FAResponseImplCopyWith<$Res> {
  __$$Verify2FAResponseImplCopyWithImpl(_$Verify2FAResponseImpl _value,
      $Res Function(_$Verify2FAResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? tokens = null,
    Object? message = freezed,
  }) {
    return _then(_$Verify2FAResponseImpl(
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserModel,
      tokens: null == tokens
          ? _value.tokens
          : tokens // ignore: cast_nullable_to_non_nullable
              as AuthTokensModel,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$Verify2FAResponseImpl implements _Verify2FAResponse {
  const _$Verify2FAResponseImpl(
      {required this.user, required this.tokens, this.message});

  factory _$Verify2FAResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$Verify2FAResponseImplFromJson(json);

  @override
  final UserModel user;
  @override
  final AuthTokensModel tokens;
  @override
  final String? message;

  @override
  String toString() {
    return 'Verify2FAResponse(user: $user, tokens: $tokens, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$Verify2FAResponseImpl &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.tokens, tokens) || other.tokens == tokens) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, user, tokens, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$Verify2FAResponseImplCopyWith<_$Verify2FAResponseImpl> get copyWith =>
      __$$Verify2FAResponseImplCopyWithImpl<_$Verify2FAResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$Verify2FAResponseImplToJson(
      this,
    );
  }
}

abstract class _Verify2FAResponse implements Verify2FAResponse {
  const factory _Verify2FAResponse(
      {required final UserModel user,
      required final AuthTokensModel tokens,
      final String? message}) = _$Verify2FAResponseImpl;

  factory _Verify2FAResponse.fromJson(Map<String, dynamic> json) =
      _$Verify2FAResponseImpl.fromJson;

  @override
  UserModel get user;
  @override
  AuthTokensModel get tokens;
  @override
  String? get message;
  @override
  @JsonKey(ignore: true)
  _$$Verify2FAResponseImplCopyWith<_$Verify2FAResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
