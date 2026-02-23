// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'verify_bvn_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CustomerPreview _$CustomerPreviewFromJson(Map<String, dynamic> json) {
  return _CustomerPreview.fromJson(json);
}

/// @nodoc
mixin _$CustomerPreview {
  String? get firstName => throw _privateConstructorUsedError;
  String? get lastName => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CustomerPreviewCopyWith<CustomerPreview> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomerPreviewCopyWith<$Res> {
  factory $CustomerPreviewCopyWith(
          CustomerPreview value, $Res Function(CustomerPreview) then) =
      _$CustomerPreviewCopyWithImpl<$Res, CustomerPreview>;
  @useResult
  $Res call({String? firstName, String? lastName, String email});
}

/// @nodoc
class _$CustomerPreviewCopyWithImpl<$Res, $Val extends CustomerPreview>
    implements $CustomerPreviewCopyWith<$Res> {
  _$CustomerPreviewCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? email = null,
  }) {
    return _then(_value.copyWith(
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CustomerPreviewImplCopyWith<$Res>
    implements $CustomerPreviewCopyWith<$Res> {
  factory _$$CustomerPreviewImplCopyWith(_$CustomerPreviewImpl value,
          $Res Function(_$CustomerPreviewImpl) then) =
      __$$CustomerPreviewImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? firstName, String? lastName, String email});
}

/// @nodoc
class __$$CustomerPreviewImplCopyWithImpl<$Res>
    extends _$CustomerPreviewCopyWithImpl<$Res, _$CustomerPreviewImpl>
    implements _$$CustomerPreviewImplCopyWith<$Res> {
  __$$CustomerPreviewImplCopyWithImpl(
      _$CustomerPreviewImpl _value, $Res Function(_$CustomerPreviewImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? email = null,
  }) {
    return _then(_$CustomerPreviewImpl(
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CustomerPreviewImpl implements _CustomerPreview {
  const _$CustomerPreviewImpl(
      {this.firstName, this.lastName, required this.email});

  factory _$CustomerPreviewImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomerPreviewImplFromJson(json);

  @override
  final String? firstName;
  @override
  final String? lastName;
  @override
  final String email;

  @override
  String toString() {
    return 'CustomerPreview(firstName: $firstName, lastName: $lastName, email: $email)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomerPreviewImpl &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.email, email) || other.email == email));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, firstName, lastName, email);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomerPreviewImplCopyWith<_$CustomerPreviewImpl> get copyWith =>
      __$$CustomerPreviewImplCopyWithImpl<_$CustomerPreviewImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CustomerPreviewImplToJson(
      this,
    );
  }
}

abstract class _CustomerPreview implements CustomerPreview {
  const factory _CustomerPreview(
      {final String? firstName,
      final String? lastName,
      required final String email}) = _$CustomerPreviewImpl;

  factory _CustomerPreview.fromJson(Map<String, dynamic> json) =
      _$CustomerPreviewImpl.fromJson;

  @override
  String? get firstName;
  @override
  String? get lastName;
  @override
  String get email;
  @override
  @JsonKey(ignore: true)
  _$$CustomerPreviewImplCopyWith<_$CustomerPreviewImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

VerifiedBvnData _$VerifiedBvnDataFromJson(Map<String, dynamic> json) {
  return _VerifiedBvnData.fromJson(json);
}

/// @nodoc
mixin _$VerifiedBvnData {
  String? get firstName => throw _privateConstructorUsedError;
  String? get lastName => throw _privateConstructorUsedError;
  String? get middleName => throw _privateConstructorUsedError;
  String? get dateOfBirth => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  String? get gender => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $VerifiedBvnDataCopyWith<VerifiedBvnData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VerifiedBvnDataCopyWith<$Res> {
  factory $VerifiedBvnDataCopyWith(
          VerifiedBvnData value, $Res Function(VerifiedBvnData) then) =
      _$VerifiedBvnDataCopyWithImpl<$Res, VerifiedBvnData>;
  @useResult
  $Res call(
      {String? firstName,
      String? lastName,
      String? middleName,
      String? dateOfBirth,
      String? phone,
      String? gender});
}

/// @nodoc
class _$VerifiedBvnDataCopyWithImpl<$Res, $Val extends VerifiedBvnData>
    implements $VerifiedBvnDataCopyWith<$Res> {
  _$VerifiedBvnDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? middleName = freezed,
    Object? dateOfBirth = freezed,
    Object? phone = freezed,
    Object? gender = freezed,
  }) {
    return _then(_value.copyWith(
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      middleName: freezed == middleName
          ? _value.middleName
          : middleName // ignore: cast_nullable_to_non_nullable
              as String?,
      dateOfBirth: freezed == dateOfBirth
          ? _value.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VerifiedBvnDataImplCopyWith<$Res>
    implements $VerifiedBvnDataCopyWith<$Res> {
  factory _$$VerifiedBvnDataImplCopyWith(_$VerifiedBvnDataImpl value,
          $Res Function(_$VerifiedBvnDataImpl) then) =
      __$$VerifiedBvnDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? firstName,
      String? lastName,
      String? middleName,
      String? dateOfBirth,
      String? phone,
      String? gender});
}

/// @nodoc
class __$$VerifiedBvnDataImplCopyWithImpl<$Res>
    extends _$VerifiedBvnDataCopyWithImpl<$Res, _$VerifiedBvnDataImpl>
    implements _$$VerifiedBvnDataImplCopyWith<$Res> {
  __$$VerifiedBvnDataImplCopyWithImpl(
      _$VerifiedBvnDataImpl _value, $Res Function(_$VerifiedBvnDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? middleName = freezed,
    Object? dateOfBirth = freezed,
    Object? phone = freezed,
    Object? gender = freezed,
  }) {
    return _then(_$VerifiedBvnDataImpl(
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      middleName: freezed == middleName
          ? _value.middleName
          : middleName // ignore: cast_nullable_to_non_nullable
              as String?,
      dateOfBirth: freezed == dateOfBirth
          ? _value.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VerifiedBvnDataImpl implements _VerifiedBvnData {
  const _$VerifiedBvnDataImpl(
      {this.firstName,
      this.lastName,
      this.middleName,
      this.dateOfBirth,
      this.phone,
      this.gender});

  factory _$VerifiedBvnDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$VerifiedBvnDataImplFromJson(json);

  @override
  final String? firstName;
  @override
  final String? lastName;
  @override
  final String? middleName;
  @override
  final String? dateOfBirth;
  @override
  final String? phone;
  @override
  final String? gender;

  @override
  String toString() {
    return 'VerifiedBvnData(firstName: $firstName, lastName: $lastName, middleName: $middleName, dateOfBirth: $dateOfBirth, phone: $phone, gender: $gender)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifiedBvnDataImpl &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.middleName, middleName) ||
                other.middleName == middleName) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.gender, gender) || other.gender == gender));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, firstName, lastName, middleName, dateOfBirth, phone, gender);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifiedBvnDataImplCopyWith<_$VerifiedBvnDataImpl> get copyWith =>
      __$$VerifiedBvnDataImplCopyWithImpl<_$VerifiedBvnDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VerifiedBvnDataImplToJson(
      this,
    );
  }
}

abstract class _VerifiedBvnData implements VerifiedBvnData {
  const factory _VerifiedBvnData(
      {final String? firstName,
      final String? lastName,
      final String? middleName,
      final String? dateOfBirth,
      final String? phone,
      final String? gender}) = _$VerifiedBvnDataImpl;

  factory _VerifiedBvnData.fromJson(Map<String, dynamic> json) =
      _$VerifiedBvnDataImpl.fromJson;

  @override
  String? get firstName;
  @override
  String? get lastName;
  @override
  String? get middleName;
  @override
  String? get dateOfBirth;
  @override
  String? get phone;
  @override
  String? get gender;
  @override
  @JsonKey(ignore: true)
  _$$VerifiedBvnDataImplCopyWith<_$VerifiedBvnDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

VerifyBvnResponse _$VerifyBvnResponseFromJson(Map<String, dynamic> json) {
  return _VerifyBvnResponse.fromJson(json);
}

/// @nodoc
mixin _$VerifyBvnResponse {
  bool get success => throw _privateConstructorUsedError;
  bool get isExistingCustomer => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// For existing customers - preview of customer data
  CustomerPreview? get customerPreview => throw _privateConstructorUsedError;

  /// For new customers - token to use in registration (valid for 30 minutes)
  String? get bvnVerificationToken => throw _privateConstructorUsedError;

  /// For new customers - verified data from BVN
  VerifiedBvnData? get verifiedData => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $VerifyBvnResponseCopyWith<VerifyBvnResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VerifyBvnResponseCopyWith<$Res> {
  factory $VerifyBvnResponseCopyWith(
          VerifyBvnResponse value, $Res Function(VerifyBvnResponse) then) =
      _$VerifyBvnResponseCopyWithImpl<$Res, VerifyBvnResponse>;
  @useResult
  $Res call(
      {bool success,
      bool isExistingCustomer,
      String message,
      CustomerPreview? customerPreview,
      String? bvnVerificationToken,
      VerifiedBvnData? verifiedData});

  $CustomerPreviewCopyWith<$Res>? get customerPreview;
  $VerifiedBvnDataCopyWith<$Res>? get verifiedData;
}

/// @nodoc
class _$VerifyBvnResponseCopyWithImpl<$Res, $Val extends VerifyBvnResponse>
    implements $VerifyBvnResponseCopyWith<$Res> {
  _$VerifyBvnResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? isExistingCustomer = null,
    Object? message = null,
    Object? customerPreview = freezed,
    Object? bvnVerificationToken = freezed,
    Object? verifiedData = freezed,
  }) {
    return _then(_value.copyWith(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      isExistingCustomer: null == isExistingCustomer
          ? _value.isExistingCustomer
          : isExistingCustomer // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      customerPreview: freezed == customerPreview
          ? _value.customerPreview
          : customerPreview // ignore: cast_nullable_to_non_nullable
              as CustomerPreview?,
      bvnVerificationToken: freezed == bvnVerificationToken
          ? _value.bvnVerificationToken
          : bvnVerificationToken // ignore: cast_nullable_to_non_nullable
              as String?,
      verifiedData: freezed == verifiedData
          ? _value.verifiedData
          : verifiedData // ignore: cast_nullable_to_non_nullable
              as VerifiedBvnData?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $CustomerPreviewCopyWith<$Res>? get customerPreview {
    if (_value.customerPreview == null) {
      return null;
    }

    return $CustomerPreviewCopyWith<$Res>(_value.customerPreview!, (value) {
      return _then(_value.copyWith(customerPreview: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $VerifiedBvnDataCopyWith<$Res>? get verifiedData {
    if (_value.verifiedData == null) {
      return null;
    }

    return $VerifiedBvnDataCopyWith<$Res>(_value.verifiedData!, (value) {
      return _then(_value.copyWith(verifiedData: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$VerifyBvnResponseImplCopyWith<$Res>
    implements $VerifyBvnResponseCopyWith<$Res> {
  factory _$$VerifyBvnResponseImplCopyWith(_$VerifyBvnResponseImpl value,
          $Res Function(_$VerifyBvnResponseImpl) then) =
      __$$VerifyBvnResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool success,
      bool isExistingCustomer,
      String message,
      CustomerPreview? customerPreview,
      String? bvnVerificationToken,
      VerifiedBvnData? verifiedData});

  @override
  $CustomerPreviewCopyWith<$Res>? get customerPreview;
  @override
  $VerifiedBvnDataCopyWith<$Res>? get verifiedData;
}

/// @nodoc
class __$$VerifyBvnResponseImplCopyWithImpl<$Res>
    extends _$VerifyBvnResponseCopyWithImpl<$Res, _$VerifyBvnResponseImpl>
    implements _$$VerifyBvnResponseImplCopyWith<$Res> {
  __$$VerifyBvnResponseImplCopyWithImpl(_$VerifyBvnResponseImpl _value,
      $Res Function(_$VerifyBvnResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? isExistingCustomer = null,
    Object? message = null,
    Object? customerPreview = freezed,
    Object? bvnVerificationToken = freezed,
    Object? verifiedData = freezed,
  }) {
    return _then(_$VerifyBvnResponseImpl(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      isExistingCustomer: null == isExistingCustomer
          ? _value.isExistingCustomer
          : isExistingCustomer // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      customerPreview: freezed == customerPreview
          ? _value.customerPreview
          : customerPreview // ignore: cast_nullable_to_non_nullable
              as CustomerPreview?,
      bvnVerificationToken: freezed == bvnVerificationToken
          ? _value.bvnVerificationToken
          : bvnVerificationToken // ignore: cast_nullable_to_non_nullable
              as String?,
      verifiedData: freezed == verifiedData
          ? _value.verifiedData
          : verifiedData // ignore: cast_nullable_to_non_nullable
              as VerifiedBvnData?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VerifyBvnResponseImpl implements _VerifyBvnResponse {
  const _$VerifyBvnResponseImpl(
      {required this.success,
      required this.isExistingCustomer,
      required this.message,
      this.customerPreview,
      this.bvnVerificationToken,
      this.verifiedData});

  factory _$VerifyBvnResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$VerifyBvnResponseImplFromJson(json);

  @override
  final bool success;
  @override
  final bool isExistingCustomer;
  @override
  final String message;

  /// For existing customers - preview of customer data
  @override
  final CustomerPreview? customerPreview;

  /// For new customers - token to use in registration (valid for 30 minutes)
  @override
  final String? bvnVerificationToken;

  /// For new customers - verified data from BVN
  @override
  final VerifiedBvnData? verifiedData;

  @override
  String toString() {
    return 'VerifyBvnResponse(success: $success, isExistingCustomer: $isExistingCustomer, message: $message, customerPreview: $customerPreview, bvnVerificationToken: $bvnVerificationToken, verifiedData: $verifiedData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyBvnResponseImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.isExistingCustomer, isExistingCustomer) ||
                other.isExistingCustomer == isExistingCustomer) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.customerPreview, customerPreview) ||
                other.customerPreview == customerPreview) &&
            (identical(other.bvnVerificationToken, bvnVerificationToken) ||
                other.bvnVerificationToken == bvnVerificationToken) &&
            (identical(other.verifiedData, verifiedData) ||
                other.verifiedData == verifiedData));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, success, isExistingCustomer,
      message, customerPreview, bvnVerificationToken, verifiedData);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyBvnResponseImplCopyWith<_$VerifyBvnResponseImpl> get copyWith =>
      __$$VerifyBvnResponseImplCopyWithImpl<_$VerifyBvnResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VerifyBvnResponseImplToJson(
      this,
    );
  }
}

abstract class _VerifyBvnResponse implements VerifyBvnResponse {
  const factory _VerifyBvnResponse(
      {required final bool success,
      required final bool isExistingCustomer,
      required final String message,
      final CustomerPreview? customerPreview,
      final String? bvnVerificationToken,
      final VerifiedBvnData? verifiedData}) = _$VerifyBvnResponseImpl;

  factory _VerifyBvnResponse.fromJson(Map<String, dynamic> json) =
      _$VerifyBvnResponseImpl.fromJson;

  @override
  bool get success;
  @override
  bool get isExistingCustomer;
  @override
  String get message;
  @override

  /// For existing customers - preview of customer data
  CustomerPreview? get customerPreview;
  @override

  /// For new customers - token to use in registration (valid for 30 minutes)
  String? get bvnVerificationToken;
  @override

  /// For new customers - verified data from BVN
  VerifiedBvnData? get verifiedData;
  @override
  @JsonKey(ignore: true)
  _$$VerifyBvnResponseImplCopyWith<_$VerifyBvnResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
