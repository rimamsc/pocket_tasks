// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'set_password_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SetPasswordRequest _$SetPasswordRequestFromJson(Map<String, dynamic> json) {
  return _SetPasswordRequest.fromJson(json);
}

/// @nodoc
mixin _$SetPasswordRequest {
  String get passwordSetupToken => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;
  String get deviceId => throw _privateConstructorUsedError;
  String get deviceName => throw _privateConstructorUsedError;
  String get deviceType => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SetPasswordRequestCopyWith<SetPasswordRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SetPasswordRequestCopyWith<$Res> {
  factory $SetPasswordRequestCopyWith(
          SetPasswordRequest value, $Res Function(SetPasswordRequest) then) =
      _$SetPasswordRequestCopyWithImpl<$Res, SetPasswordRequest>;
  @useResult
  $Res call(
      {String passwordSetupToken,
      String password,
      String deviceId,
      String deviceName,
      String deviceType});
}

/// @nodoc
class _$SetPasswordRequestCopyWithImpl<$Res, $Val extends SetPasswordRequest>
    implements $SetPasswordRequestCopyWith<$Res> {
  _$SetPasswordRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? passwordSetupToken = null,
    Object? password = null,
    Object? deviceId = null,
    Object? deviceName = null,
    Object? deviceType = null,
  }) {
    return _then(_value.copyWith(
      passwordSetupToken: null == passwordSetupToken
          ? _value.passwordSetupToken
          : passwordSetupToken // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      deviceName: null == deviceName
          ? _value.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
              as String,
      deviceType: null == deviceType
          ? _value.deviceType
          : deviceType // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SetPasswordRequestImplCopyWith<$Res>
    implements $SetPasswordRequestCopyWith<$Res> {
  factory _$$SetPasswordRequestImplCopyWith(_$SetPasswordRequestImpl value,
          $Res Function(_$SetPasswordRequestImpl) then) =
      __$$SetPasswordRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String passwordSetupToken,
      String password,
      String deviceId,
      String deviceName,
      String deviceType});
}

/// @nodoc
class __$$SetPasswordRequestImplCopyWithImpl<$Res>
    extends _$SetPasswordRequestCopyWithImpl<$Res, _$SetPasswordRequestImpl>
    implements _$$SetPasswordRequestImplCopyWith<$Res> {
  __$$SetPasswordRequestImplCopyWithImpl(_$SetPasswordRequestImpl _value,
      $Res Function(_$SetPasswordRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? passwordSetupToken = null,
    Object? password = null,
    Object? deviceId = null,
    Object? deviceName = null,
    Object? deviceType = null,
  }) {
    return _then(_$SetPasswordRequestImpl(
      passwordSetupToken: null == passwordSetupToken
          ? _value.passwordSetupToken
          : passwordSetupToken // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      deviceName: null == deviceName
          ? _value.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
              as String,
      deviceType: null == deviceType
          ? _value.deviceType
          : deviceType // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SetPasswordRequestImpl implements _SetPasswordRequest {
  const _$SetPasswordRequestImpl(
      {required this.passwordSetupToken,
      required this.password,
      required this.deviceId,
      required this.deviceName,
      required this.deviceType});

  factory _$SetPasswordRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$SetPasswordRequestImplFromJson(json);

  @override
  final String passwordSetupToken;
  @override
  final String password;
  @override
  final String deviceId;
  @override
  final String deviceName;
  @override
  final String deviceType;

  @override
  String toString() {
    return 'SetPasswordRequest(passwordSetupToken: $passwordSetupToken, password: $password, deviceId: $deviceId, deviceName: $deviceName, deviceType: $deviceType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SetPasswordRequestImpl &&
            (identical(other.passwordSetupToken, passwordSetupToken) ||
                other.passwordSetupToken == passwordSetupToken) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.deviceName, deviceName) ||
                other.deviceName == deviceName) &&
            (identical(other.deviceType, deviceType) ||
                other.deviceType == deviceType));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, passwordSetupToken, password,
      deviceId, deviceName, deviceType);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SetPasswordRequestImplCopyWith<_$SetPasswordRequestImpl> get copyWith =>
      __$$SetPasswordRequestImplCopyWithImpl<_$SetPasswordRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SetPasswordRequestImplToJson(
      this,
    );
  }
}

abstract class _SetPasswordRequest implements SetPasswordRequest {
  const factory _SetPasswordRequest(
      {required final String passwordSetupToken,
      required final String password,
      required final String deviceId,
      required final String deviceName,
      required final String deviceType}) = _$SetPasswordRequestImpl;

  factory _SetPasswordRequest.fromJson(Map<String, dynamic> json) =
      _$SetPasswordRequestImpl.fromJson;

  @override
  String get passwordSetupToken;
  @override
  String get password;
  @override
  String get deviceId;
  @override
  String get deviceName;
  @override
  String get deviceType;
  @override
  @JsonKey(ignore: true)
  _$$SetPasswordRequestImplCopyWith<_$SetPasswordRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
