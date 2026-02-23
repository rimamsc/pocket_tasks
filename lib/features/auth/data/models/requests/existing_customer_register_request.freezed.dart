// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'existing_customer_register_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ExistingCustomerRegisterRequest _$ExistingCustomerRegisterRequestFromJson(
    Map<String, dynamic> json) {
  return _ExistingCustomerRegisterRequest.fromJson(json);
}

/// @nodoc
mixin _$ExistingCustomerRegisterRequest {
  String get bvn => throw _privateConstructorUsedError;
  String get customerId => throw _privateConstructorUsedError;
  String get deviceId => throw _privateConstructorUsedError;
  String get deviceName => throw _privateConstructorUsedError;
  String get deviceType => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ExistingCustomerRegisterRequestCopyWith<ExistingCustomerRegisterRequest>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExistingCustomerRegisterRequestCopyWith<$Res> {
  factory $ExistingCustomerRegisterRequestCopyWith(
          ExistingCustomerRegisterRequest value,
          $Res Function(ExistingCustomerRegisterRequest) then) =
      _$ExistingCustomerRegisterRequestCopyWithImpl<$Res,
          ExistingCustomerRegisterRequest>;
  @useResult
  $Res call(
      {String bvn,
      String customerId,
      String deviceId,
      String deviceName,
      String deviceType});
}

/// @nodoc
class _$ExistingCustomerRegisterRequestCopyWithImpl<$Res,
        $Val extends ExistingCustomerRegisterRequest>
    implements $ExistingCustomerRegisterRequestCopyWith<$Res> {
  _$ExistingCustomerRegisterRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bvn = null,
    Object? customerId = null,
    Object? deviceId = null,
    Object? deviceName = null,
    Object? deviceType = null,
  }) {
    return _then(_value.copyWith(
      bvn: null == bvn
          ? _value.bvn
          : bvn // ignore: cast_nullable_to_non_nullable
              as String,
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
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
abstract class _$$ExistingCustomerRegisterRequestImplCopyWith<$Res>
    implements $ExistingCustomerRegisterRequestCopyWith<$Res> {
  factory _$$ExistingCustomerRegisterRequestImplCopyWith(
          _$ExistingCustomerRegisterRequestImpl value,
          $Res Function(_$ExistingCustomerRegisterRequestImpl) then) =
      __$$ExistingCustomerRegisterRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String bvn,
      String customerId,
      String deviceId,
      String deviceName,
      String deviceType});
}

/// @nodoc
class __$$ExistingCustomerRegisterRequestImplCopyWithImpl<$Res>
    extends _$ExistingCustomerRegisterRequestCopyWithImpl<$Res,
        _$ExistingCustomerRegisterRequestImpl>
    implements _$$ExistingCustomerRegisterRequestImplCopyWith<$Res> {
  __$$ExistingCustomerRegisterRequestImplCopyWithImpl(
      _$ExistingCustomerRegisterRequestImpl _value,
      $Res Function(_$ExistingCustomerRegisterRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bvn = null,
    Object? customerId = null,
    Object? deviceId = null,
    Object? deviceName = null,
    Object? deviceType = null,
  }) {
    return _then(_$ExistingCustomerRegisterRequestImpl(
      bvn: null == bvn
          ? _value.bvn
          : bvn // ignore: cast_nullable_to_non_nullable
              as String,
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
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
class _$ExistingCustomerRegisterRequestImpl
    implements _ExistingCustomerRegisterRequest {
  const _$ExistingCustomerRegisterRequestImpl(
      {required this.bvn,
      required this.customerId,
      required this.deviceId,
      required this.deviceName,
      required this.deviceType});

  factory _$ExistingCustomerRegisterRequestImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ExistingCustomerRegisterRequestImplFromJson(json);

  @override
  final String bvn;
  @override
  final String customerId;
  @override
  final String deviceId;
  @override
  final String deviceName;
  @override
  final String deviceType;

  @override
  String toString() {
    return 'ExistingCustomerRegisterRequest(bvn: $bvn, customerId: $customerId, deviceId: $deviceId, deviceName: $deviceName, deviceType: $deviceType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExistingCustomerRegisterRequestImpl &&
            (identical(other.bvn, bvn) || other.bvn == bvn) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.deviceName, deviceName) ||
                other.deviceName == deviceName) &&
            (identical(other.deviceType, deviceType) ||
                other.deviceType == deviceType));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, bvn, customerId, deviceId, deviceName, deviceType);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ExistingCustomerRegisterRequestImplCopyWith<
          _$ExistingCustomerRegisterRequestImpl>
      get copyWith => __$$ExistingCustomerRegisterRequestImplCopyWithImpl<
          _$ExistingCustomerRegisterRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExistingCustomerRegisterRequestImplToJson(
      this,
    );
  }
}

abstract class _ExistingCustomerRegisterRequest
    implements ExistingCustomerRegisterRequest {
  const factory _ExistingCustomerRegisterRequest(
          {required final String bvn,
          required final String customerId,
          required final String deviceId,
          required final String deviceName,
          required final String deviceType}) =
      _$ExistingCustomerRegisterRequestImpl;

  factory _ExistingCustomerRegisterRequest.fromJson(Map<String, dynamic> json) =
      _$ExistingCustomerRegisterRequestImpl.fromJson;

  @override
  String get bvn;
  @override
  String get customerId;
  @override
  String get deviceId;
  @override
  String get deviceName;
  @override
  String get deviceType;
  @override
  @JsonKey(ignore: true)
  _$$ExistingCustomerRegisterRequestImplCopyWith<
          _$ExistingCustomerRegisterRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}
