// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'verify_2fa_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Verify2FARequest _$Verify2FARequestFromJson(Map<String, dynamic> json) {
  return _Verify2FARequest.fromJson(json);
}

/// @nodoc
mixin _$Verify2FARequest {
  /// Temporary token received from login when 2FA is required.
  String get twoFactorToken => throw _privateConstructorUsedError;

  /// 6-8 character code from authenticator app or backup code.
  String get twoFactorCode => throw _privateConstructorUsedError;

  /// IP address of the user.
  String? get ipAddress => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $Verify2FARequestCopyWith<Verify2FARequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $Verify2FARequestCopyWith<$Res> {
  factory $Verify2FARequestCopyWith(
          Verify2FARequest value, $Res Function(Verify2FARequest) then) =
      _$Verify2FARequestCopyWithImpl<$Res, Verify2FARequest>;
  @useResult
  $Res call({String twoFactorToken, String twoFactorCode, String? ipAddress});
}

/// @nodoc
class _$Verify2FARequestCopyWithImpl<$Res, $Val extends Verify2FARequest>
    implements $Verify2FARequestCopyWith<$Res> {
  _$Verify2FARequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? twoFactorToken = null,
    Object? twoFactorCode = null,
    Object? ipAddress = freezed,
  }) {
    return _then(_value.copyWith(
      twoFactorToken: null == twoFactorToken
          ? _value.twoFactorToken
          : twoFactorToken // ignore: cast_nullable_to_non_nullable
              as String,
      twoFactorCode: null == twoFactorCode
          ? _value.twoFactorCode
          : twoFactorCode // ignore: cast_nullable_to_non_nullable
              as String,
      ipAddress: freezed == ipAddress
          ? _value.ipAddress
          : ipAddress // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$Verify2FARequestImplCopyWith<$Res>
    implements $Verify2FARequestCopyWith<$Res> {
  factory _$$Verify2FARequestImplCopyWith(_$Verify2FARequestImpl value,
          $Res Function(_$Verify2FARequestImpl) then) =
      __$$Verify2FARequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String twoFactorToken, String twoFactorCode, String? ipAddress});
}

/// @nodoc
class __$$Verify2FARequestImplCopyWithImpl<$Res>
    extends _$Verify2FARequestCopyWithImpl<$Res, _$Verify2FARequestImpl>
    implements _$$Verify2FARequestImplCopyWith<$Res> {
  __$$Verify2FARequestImplCopyWithImpl(_$Verify2FARequestImpl _value,
      $Res Function(_$Verify2FARequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? twoFactorToken = null,
    Object? twoFactorCode = null,
    Object? ipAddress = freezed,
  }) {
    return _then(_$Verify2FARequestImpl(
      twoFactorToken: null == twoFactorToken
          ? _value.twoFactorToken
          : twoFactorToken // ignore: cast_nullable_to_non_nullable
              as String,
      twoFactorCode: null == twoFactorCode
          ? _value.twoFactorCode
          : twoFactorCode // ignore: cast_nullable_to_non_nullable
              as String,
      ipAddress: freezed == ipAddress
          ? _value.ipAddress
          : ipAddress // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$Verify2FARequestImpl implements _Verify2FARequest {
  const _$Verify2FARequestImpl(
      {required this.twoFactorToken,
      required this.twoFactorCode,
      this.ipAddress});

  factory _$Verify2FARequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$Verify2FARequestImplFromJson(json);

  /// Temporary token received from login when 2FA is required.
  @override
  final String twoFactorToken;

  /// 6-8 character code from authenticator app or backup code.
  @override
  final String twoFactorCode;

  /// IP address of the user.
  @override
  final String? ipAddress;

  @override
  String toString() {
    return 'Verify2FARequest(twoFactorToken: $twoFactorToken, twoFactorCode: $twoFactorCode, ipAddress: $ipAddress)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$Verify2FARequestImpl &&
            (identical(other.twoFactorToken, twoFactorToken) ||
                other.twoFactorToken == twoFactorToken) &&
            (identical(other.twoFactorCode, twoFactorCode) ||
                other.twoFactorCode == twoFactorCode) &&
            (identical(other.ipAddress, ipAddress) ||
                other.ipAddress == ipAddress));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, twoFactorToken, twoFactorCode, ipAddress);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$Verify2FARequestImplCopyWith<_$Verify2FARequestImpl> get copyWith =>
      __$$Verify2FARequestImplCopyWithImpl<_$Verify2FARequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$Verify2FARequestImplToJson(
      this,
    );
  }
}

abstract class _Verify2FARequest implements Verify2FARequest {
  const factory _Verify2FARequest(
      {required final String twoFactorToken,
      required final String twoFactorCode,
      final String? ipAddress}) = _$Verify2FARequestImpl;

  factory _Verify2FARequest.fromJson(Map<String, dynamic> json) =
      _$Verify2FARequestImpl.fromJson;

  @override

  /// Temporary token received from login when 2FA is required.
  String get twoFactorToken;
  @override

  /// 6-8 character code from authenticator app or backup code.
  String get twoFactorCode;
  @override

  /// IP address of the user.
  String? get ipAddress;
  @override
  @JsonKey(ignore: true)
  _$$Verify2FARequestImplCopyWith<_$Verify2FARequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
