// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'verify_reset_code_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

VerifyResetCodeRequest _$VerifyResetCodeRequestFromJson(
    Map<String, dynamic> json) {
  return _VerifyResetCodeRequest.fromJson(json);
}

/// @nodoc
mixin _$VerifyResetCodeRequest {
  String get email => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $VerifyResetCodeRequestCopyWith<VerifyResetCodeRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VerifyResetCodeRequestCopyWith<$Res> {
  factory $VerifyResetCodeRequestCopyWith(VerifyResetCodeRequest value,
          $Res Function(VerifyResetCodeRequest) then) =
      _$VerifyResetCodeRequestCopyWithImpl<$Res, VerifyResetCodeRequest>;
  @useResult
  $Res call({String email, String code});
}

/// @nodoc
class _$VerifyResetCodeRequestCopyWithImpl<$Res,
        $Val extends VerifyResetCodeRequest>
    implements $VerifyResetCodeRequestCopyWith<$Res> {
  _$VerifyResetCodeRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? code = null,
  }) {
    return _then(_value.copyWith(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VerifyResetCodeRequestImplCopyWith<$Res>
    implements $VerifyResetCodeRequestCopyWith<$Res> {
  factory _$$VerifyResetCodeRequestImplCopyWith(
          _$VerifyResetCodeRequestImpl value,
          $Res Function(_$VerifyResetCodeRequestImpl) then) =
      __$$VerifyResetCodeRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String email, String code});
}

/// @nodoc
class __$$VerifyResetCodeRequestImplCopyWithImpl<$Res>
    extends _$VerifyResetCodeRequestCopyWithImpl<$Res,
        _$VerifyResetCodeRequestImpl>
    implements _$$VerifyResetCodeRequestImplCopyWith<$Res> {
  __$$VerifyResetCodeRequestImplCopyWithImpl(
      _$VerifyResetCodeRequestImpl _value,
      $Res Function(_$VerifyResetCodeRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? code = null,
  }) {
    return _then(_$VerifyResetCodeRequestImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VerifyResetCodeRequestImpl implements _VerifyResetCodeRequest {
  const _$VerifyResetCodeRequestImpl({required this.email, required this.code});

  factory _$VerifyResetCodeRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$VerifyResetCodeRequestImplFromJson(json);

  @override
  final String email;
  @override
  final String code;

  @override
  String toString() {
    return 'VerifyResetCodeRequest(email: $email, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyResetCodeRequestImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, email, code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyResetCodeRequestImplCopyWith<_$VerifyResetCodeRequestImpl>
      get copyWith => __$$VerifyResetCodeRequestImplCopyWithImpl<
          _$VerifyResetCodeRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VerifyResetCodeRequestImplToJson(
      this,
    );
  }
}

abstract class _VerifyResetCodeRequest implements VerifyResetCodeRequest {
  const factory _VerifyResetCodeRequest(
      {required final String email,
      required final String code}) = _$VerifyResetCodeRequestImpl;

  factory _VerifyResetCodeRequest.fromJson(Map<String, dynamic> json) =
      _$VerifyResetCodeRequestImpl.fromJson;

  @override
  String get email;
  @override
  String get code;
  @override
  @JsonKey(ignore: true)
  _$$VerifyResetCodeRequestImplCopyWith<_$VerifyResetCodeRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}
