// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'new_customer_register_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

NewCustomerRegisterRequest _$NewCustomerRegisterRequestFromJson(
    Map<String, dynamic> json) {
  return _NewCustomerRegisterRequest.fromJson(json);
}

/// @nodoc
mixin _$NewCustomerRegisterRequest {
  String get bvn => throw _privateConstructorUsedError;

  /// Token from BVN verification (valid for 30 minutes)
  String? get bvnVerificationToken => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;
  String get firstName => throw _privateConstructorUsedError;
  String get lastName => throw _privateConstructorUsedError;
  String? get middleName => throw _privateConstructorUsedError;
  String get dateOfBirth => throw _privateConstructorUsedError;
  String get gender => throw _privateConstructorUsedError;
  String get deviceId => throw _privateConstructorUsedError;
  String get deviceName => throw _privateConstructorUsedError;
  String get deviceType => throw _privateConstructorUsedError;
  String? get ipAddress => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NewCustomerRegisterRequestCopyWith<NewCustomerRegisterRequest>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NewCustomerRegisterRequestCopyWith<$Res> {
  factory $NewCustomerRegisterRequestCopyWith(NewCustomerRegisterRequest value,
          $Res Function(NewCustomerRegisterRequest) then) =
      _$NewCustomerRegisterRequestCopyWithImpl<$Res,
          NewCustomerRegisterRequest>;
  @useResult
  $Res call(
      {String bvn,
      String? bvnVerificationToken,
      String email,
      String phone,
      String password,
      String firstName,
      String lastName,
      String? middleName,
      String dateOfBirth,
      String gender,
      String deviceId,
      String deviceName,
      String deviceType,
      String? ipAddress});
}

/// @nodoc
class _$NewCustomerRegisterRequestCopyWithImpl<$Res,
        $Val extends NewCustomerRegisterRequest>
    implements $NewCustomerRegisterRequestCopyWith<$Res> {
  _$NewCustomerRegisterRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bvn = null,
    Object? bvnVerificationToken = freezed,
    Object? email = null,
    Object? phone = null,
    Object? password = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? middleName = freezed,
    Object? dateOfBirth = null,
    Object? gender = null,
    Object? deviceId = null,
    Object? deviceName = null,
    Object? deviceType = null,
    Object? ipAddress = freezed,
  }) {
    return _then(_value.copyWith(
      bvn: null == bvn
          ? _value.bvn
          : bvn // ignore: cast_nullable_to_non_nullable
              as String,
      bvnVerificationToken: freezed == bvnVerificationToken
          ? _value.bvnVerificationToken
          : bvnVerificationToken // ignore: cast_nullable_to_non_nullable
              as String?,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      middleName: freezed == middleName
          ? _value.middleName
          : middleName // ignore: cast_nullable_to_non_nullable
              as String?,
      dateOfBirth: null == dateOfBirth
          ? _value.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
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
      ipAddress: freezed == ipAddress
          ? _value.ipAddress
          : ipAddress // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NewCustomerRegisterRequestImplCopyWith<$Res>
    implements $NewCustomerRegisterRequestCopyWith<$Res> {
  factory _$$NewCustomerRegisterRequestImplCopyWith(
          _$NewCustomerRegisterRequestImpl value,
          $Res Function(_$NewCustomerRegisterRequestImpl) then) =
      __$$NewCustomerRegisterRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String bvn,
      String? bvnVerificationToken,
      String email,
      String phone,
      String password,
      String firstName,
      String lastName,
      String? middleName,
      String dateOfBirth,
      String gender,
      String deviceId,
      String deviceName,
      String deviceType,
      String? ipAddress});
}

/// @nodoc
class __$$NewCustomerRegisterRequestImplCopyWithImpl<$Res>
    extends _$NewCustomerRegisterRequestCopyWithImpl<$Res,
        _$NewCustomerRegisterRequestImpl>
    implements _$$NewCustomerRegisterRequestImplCopyWith<$Res> {
  __$$NewCustomerRegisterRequestImplCopyWithImpl(
      _$NewCustomerRegisterRequestImpl _value,
      $Res Function(_$NewCustomerRegisterRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bvn = null,
    Object? bvnVerificationToken = freezed,
    Object? email = null,
    Object? phone = null,
    Object? password = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? middleName = freezed,
    Object? dateOfBirth = null,
    Object? gender = null,
    Object? deviceId = null,
    Object? deviceName = null,
    Object? deviceType = null,
    Object? ipAddress = freezed,
  }) {
    return _then(_$NewCustomerRegisterRequestImpl(
      bvn: null == bvn
          ? _value.bvn
          : bvn // ignore: cast_nullable_to_non_nullable
              as String,
      bvnVerificationToken: freezed == bvnVerificationToken
          ? _value.bvnVerificationToken
          : bvnVerificationToken // ignore: cast_nullable_to_non_nullable
              as String?,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      middleName: freezed == middleName
          ? _value.middleName
          : middleName // ignore: cast_nullable_to_non_nullable
              as String?,
      dateOfBirth: null == dateOfBirth
          ? _value.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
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
      ipAddress: freezed == ipAddress
          ? _value.ipAddress
          : ipAddress // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NewCustomerRegisterRequestImpl implements _NewCustomerRegisterRequest {
  const _$NewCustomerRegisterRequestImpl(
      {required this.bvn,
      this.bvnVerificationToken,
      required this.email,
      required this.phone,
      required this.password,
      required this.firstName,
      required this.lastName,
      this.middleName,
      required this.dateOfBirth,
      required this.gender,
      required this.deviceId,
      required this.deviceName,
      required this.deviceType,
      this.ipAddress});

  factory _$NewCustomerRegisterRequestImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$NewCustomerRegisterRequestImplFromJson(json);

  @override
  final String bvn;

  /// Token from BVN verification (valid for 30 minutes)
  @override
  final String? bvnVerificationToken;
  @override
  final String email;
  @override
  final String phone;
  @override
  final String password;
  @override
  final String firstName;
  @override
  final String lastName;
  @override
  final String? middleName;
  @override
  final String dateOfBirth;
  @override
  final String gender;
  @override
  final String deviceId;
  @override
  final String deviceName;
  @override
  final String deviceType;
  @override
  final String? ipAddress;

  @override
  String toString() {
    return 'NewCustomerRegisterRequest(bvn: $bvn, bvnVerificationToken: $bvnVerificationToken, email: $email, phone: $phone, password: $password, firstName: $firstName, lastName: $lastName, middleName: $middleName, dateOfBirth: $dateOfBirth, gender: $gender, deviceId: $deviceId, deviceName: $deviceName, deviceType: $deviceType, ipAddress: $ipAddress)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NewCustomerRegisterRequestImpl &&
            (identical(other.bvn, bvn) || other.bvn == bvn) &&
            (identical(other.bvnVerificationToken, bvnVerificationToken) ||
                other.bvnVerificationToken == bvnVerificationToken) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.middleName, middleName) ||
                other.middleName == middleName) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.deviceName, deviceName) ||
                other.deviceName == deviceName) &&
            (identical(other.deviceType, deviceType) ||
                other.deviceType == deviceType) &&
            (identical(other.ipAddress, ipAddress) ||
                other.ipAddress == ipAddress));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      bvn,
      bvnVerificationToken,
      email,
      phone,
      password,
      firstName,
      lastName,
      middleName,
      dateOfBirth,
      gender,
      deviceId,
      deviceName,
      deviceType,
      ipAddress);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NewCustomerRegisterRequestImplCopyWith<_$NewCustomerRegisterRequestImpl>
      get copyWith => __$$NewCustomerRegisterRequestImplCopyWithImpl<
          _$NewCustomerRegisterRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NewCustomerRegisterRequestImplToJson(
      this,
    );
  }
}

abstract class _NewCustomerRegisterRequest
    implements NewCustomerRegisterRequest {
  const factory _NewCustomerRegisterRequest(
      {required final String bvn,
      final String? bvnVerificationToken,
      required final String email,
      required final String phone,
      required final String password,
      required final String firstName,
      required final String lastName,
      final String? middleName,
      required final String dateOfBirth,
      required final String gender,
      required final String deviceId,
      required final String deviceName,
      required final String deviceType,
      final String? ipAddress}) = _$NewCustomerRegisterRequestImpl;

  factory _NewCustomerRegisterRequest.fromJson(Map<String, dynamic> json) =
      _$NewCustomerRegisterRequestImpl.fromJson;

  @override
  String get bvn;
  @override

  /// Token from BVN verification (valid for 30 minutes)
  String? get bvnVerificationToken;
  @override
  String get email;
  @override
  String get phone;
  @override
  String get password;
  @override
  String get firstName;
  @override
  String get lastName;
  @override
  String? get middleName;
  @override
  String get dateOfBirth;
  @override
  String get gender;
  @override
  String get deviceId;
  @override
  String get deviceName;
  @override
  String get deviceType;
  @override
  String? get ipAddress;
  @override
  @JsonKey(ignore: true)
  _$$NewCustomerRegisterRequestImplCopyWith<_$NewCustomerRegisterRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}
