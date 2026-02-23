// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'verify_otp_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$VerifyOtpState {
  String get otp => throw _privateConstructorUsedError;
  bool get showErrorMessages => throw _privateConstructorUsedError;
  int get remainingTime => throw _privateConstructorUsedError;
  bool get isResending => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String otp, bool showErrorMessages,
            int remainingTime, bool isResending)
        initial,
    required TResult Function(String otp, bool showErrorMessages,
            int remainingTime, bool isResending)
        inputChanged,
    required TResult Function(String otp, bool showErrorMessages,
            int remainingTime, bool isResending)
        loading,
    required TResult Function(
            Either<Failure, VerifyOtpEntity> result,
            String otp,
            bool showErrorMessages,
            int remainingTime,
            bool isResending)
        result,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        initial,
    TResult? Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        inputChanged,
    TResult? Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        loading,
    TResult? Function(Either<Failure, VerifyOtpEntity> result, String otp,
            bool showErrorMessages, int remainingTime, bool isResending)?
        result,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        initial,
    TResult Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        inputChanged,
    TResult Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        loading,
    TResult Function(Either<Failure, VerifyOtpEntity> result, String otp,
            bool showErrorMessages, int remainingTime, bool isResending)?
        result,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(VerifyOtpInitial value) initial,
    required TResult Function(VerifyOtpInputChanged value) inputChanged,
    required TResult Function(VerifyOtpLoading value) loading,
    required TResult Function(VerifyOtpResult value) result,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(VerifyOtpInitial value)? initial,
    TResult? Function(VerifyOtpInputChanged value)? inputChanged,
    TResult? Function(VerifyOtpLoading value)? loading,
    TResult? Function(VerifyOtpResult value)? result,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(VerifyOtpInitial value)? initial,
    TResult Function(VerifyOtpInputChanged value)? inputChanged,
    TResult Function(VerifyOtpLoading value)? loading,
    TResult Function(VerifyOtpResult value)? result,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $VerifyOtpStateCopyWith<VerifyOtpState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VerifyOtpStateCopyWith<$Res> {
  factory $VerifyOtpStateCopyWith(
          VerifyOtpState value, $Res Function(VerifyOtpState) then) =
      _$VerifyOtpStateCopyWithImpl<$Res, VerifyOtpState>;
  @useResult
  $Res call(
      {String otp,
      bool showErrorMessages,
      int remainingTime,
      bool isResending});
}

/// @nodoc
class _$VerifyOtpStateCopyWithImpl<$Res, $Val extends VerifyOtpState>
    implements $VerifyOtpStateCopyWith<$Res> {
  _$VerifyOtpStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? otp = null,
    Object? showErrorMessages = null,
    Object? remainingTime = null,
    Object? isResending = null,
  }) {
    return _then(_value.copyWith(
      otp: null == otp
          ? _value.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
      remainingTime: null == remainingTime
          ? _value.remainingTime
          : remainingTime // ignore: cast_nullable_to_non_nullable
              as int,
      isResending: null == isResending
          ? _value.isResending
          : isResending // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VerifyOtpInitialImplCopyWith<$Res>
    implements $VerifyOtpStateCopyWith<$Res> {
  factory _$$VerifyOtpInitialImplCopyWith(_$VerifyOtpInitialImpl value,
          $Res Function(_$VerifyOtpInitialImpl) then) =
      __$$VerifyOtpInitialImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String otp,
      bool showErrorMessages,
      int remainingTime,
      bool isResending});
}

/// @nodoc
class __$$VerifyOtpInitialImplCopyWithImpl<$Res>
    extends _$VerifyOtpStateCopyWithImpl<$Res, _$VerifyOtpInitialImpl>
    implements _$$VerifyOtpInitialImplCopyWith<$Res> {
  __$$VerifyOtpInitialImplCopyWithImpl(_$VerifyOtpInitialImpl _value,
      $Res Function(_$VerifyOtpInitialImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? otp = null,
    Object? showErrorMessages = null,
    Object? remainingTime = null,
    Object? isResending = null,
  }) {
    return _then(_$VerifyOtpInitialImpl(
      otp: null == otp
          ? _value.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
      remainingTime: null == remainingTime
          ? _value.remainingTime
          : remainingTime // ignore: cast_nullable_to_non_nullable
              as int,
      isResending: null == isResending
          ? _value.isResending
          : isResending // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$VerifyOtpInitialImpl implements VerifyOtpInitial {
  const _$VerifyOtpInitialImpl(
      {this.otp = '',
      this.showErrorMessages = false,
      this.remainingTime = 0,
      this.isResending = false});

  @override
  @JsonKey()
  final String otp;
  @override
  @JsonKey()
  final bool showErrorMessages;
  @override
  @JsonKey()
  final int remainingTime;
  @override
  @JsonKey()
  final bool isResending;

  @override
  String toString() {
    return 'VerifyOtpState.initial(otp: $otp, showErrorMessages: $showErrorMessages, remainingTime: $remainingTime, isResending: $isResending)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyOtpInitialImpl &&
            (identical(other.otp, otp) || other.otp == otp) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages) &&
            (identical(other.remainingTime, remainingTime) ||
                other.remainingTime == remainingTime) &&
            (identical(other.isResending, isResending) ||
                other.isResending == isResending));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, otp, showErrorMessages, remainingTime, isResending);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyOtpInitialImplCopyWith<_$VerifyOtpInitialImpl> get copyWith =>
      __$$VerifyOtpInitialImplCopyWithImpl<_$VerifyOtpInitialImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String otp, bool showErrorMessages,
            int remainingTime, bool isResending)
        initial,
    required TResult Function(String otp, bool showErrorMessages,
            int remainingTime, bool isResending)
        inputChanged,
    required TResult Function(String otp, bool showErrorMessages,
            int remainingTime, bool isResending)
        loading,
    required TResult Function(
            Either<Failure, VerifyOtpEntity> result,
            String otp,
            bool showErrorMessages,
            int remainingTime,
            bool isResending)
        result,
  }) {
    return initial(otp, showErrorMessages, remainingTime, isResending);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        initial,
    TResult? Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        inputChanged,
    TResult? Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        loading,
    TResult? Function(Either<Failure, VerifyOtpEntity> result, String otp,
            bool showErrorMessages, int remainingTime, bool isResending)?
        result,
  }) {
    return initial?.call(otp, showErrorMessages, remainingTime, isResending);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        initial,
    TResult Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        inputChanged,
    TResult Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        loading,
    TResult Function(Either<Failure, VerifyOtpEntity> result, String otp,
            bool showErrorMessages, int remainingTime, bool isResending)?
        result,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(otp, showErrorMessages, remainingTime, isResending);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(VerifyOtpInitial value) initial,
    required TResult Function(VerifyOtpInputChanged value) inputChanged,
    required TResult Function(VerifyOtpLoading value) loading,
    required TResult Function(VerifyOtpResult value) result,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(VerifyOtpInitial value)? initial,
    TResult? Function(VerifyOtpInputChanged value)? inputChanged,
    TResult? Function(VerifyOtpLoading value)? loading,
    TResult? Function(VerifyOtpResult value)? result,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(VerifyOtpInitial value)? initial,
    TResult Function(VerifyOtpInputChanged value)? inputChanged,
    TResult Function(VerifyOtpLoading value)? loading,
    TResult Function(VerifyOtpResult value)? result,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class VerifyOtpInitial implements VerifyOtpState {
  const factory VerifyOtpInitial(
      {final String otp,
      final bool showErrorMessages,
      final int remainingTime,
      final bool isResending}) = _$VerifyOtpInitialImpl;

  @override
  String get otp;
  @override
  bool get showErrorMessages;
  @override
  int get remainingTime;
  @override
  bool get isResending;
  @override
  @JsonKey(ignore: true)
  _$$VerifyOtpInitialImplCopyWith<_$VerifyOtpInitialImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$VerifyOtpInputChangedImplCopyWith<$Res>
    implements $VerifyOtpStateCopyWith<$Res> {
  factory _$$VerifyOtpInputChangedImplCopyWith(
          _$VerifyOtpInputChangedImpl value,
          $Res Function(_$VerifyOtpInputChangedImpl) then) =
      __$$VerifyOtpInputChangedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String otp,
      bool showErrorMessages,
      int remainingTime,
      bool isResending});
}

/// @nodoc
class __$$VerifyOtpInputChangedImplCopyWithImpl<$Res>
    extends _$VerifyOtpStateCopyWithImpl<$Res, _$VerifyOtpInputChangedImpl>
    implements _$$VerifyOtpInputChangedImplCopyWith<$Res> {
  __$$VerifyOtpInputChangedImplCopyWithImpl(_$VerifyOtpInputChangedImpl _value,
      $Res Function(_$VerifyOtpInputChangedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? otp = null,
    Object? showErrorMessages = null,
    Object? remainingTime = null,
    Object? isResending = null,
  }) {
    return _then(_$VerifyOtpInputChangedImpl(
      otp: null == otp
          ? _value.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
      remainingTime: null == remainingTime
          ? _value.remainingTime
          : remainingTime // ignore: cast_nullable_to_non_nullable
              as int,
      isResending: null == isResending
          ? _value.isResending
          : isResending // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$VerifyOtpInputChangedImpl implements VerifyOtpInputChanged {
  const _$VerifyOtpInputChangedImpl(
      {required this.otp,
      required this.showErrorMessages,
      this.remainingTime = 0,
      this.isResending = false});

  @override
  final String otp;
  @override
  final bool showErrorMessages;
  @override
  @JsonKey()
  final int remainingTime;
  @override
  @JsonKey()
  final bool isResending;

  @override
  String toString() {
    return 'VerifyOtpState.inputChanged(otp: $otp, showErrorMessages: $showErrorMessages, remainingTime: $remainingTime, isResending: $isResending)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyOtpInputChangedImpl &&
            (identical(other.otp, otp) || other.otp == otp) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages) &&
            (identical(other.remainingTime, remainingTime) ||
                other.remainingTime == remainingTime) &&
            (identical(other.isResending, isResending) ||
                other.isResending == isResending));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, otp, showErrorMessages, remainingTime, isResending);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyOtpInputChangedImplCopyWith<_$VerifyOtpInputChangedImpl>
      get copyWith => __$$VerifyOtpInputChangedImplCopyWithImpl<
          _$VerifyOtpInputChangedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String otp, bool showErrorMessages,
            int remainingTime, bool isResending)
        initial,
    required TResult Function(String otp, bool showErrorMessages,
            int remainingTime, bool isResending)
        inputChanged,
    required TResult Function(String otp, bool showErrorMessages,
            int remainingTime, bool isResending)
        loading,
    required TResult Function(
            Either<Failure, VerifyOtpEntity> result,
            String otp,
            bool showErrorMessages,
            int remainingTime,
            bool isResending)
        result,
  }) {
    return inputChanged(otp, showErrorMessages, remainingTime, isResending);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        initial,
    TResult? Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        inputChanged,
    TResult? Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        loading,
    TResult? Function(Either<Failure, VerifyOtpEntity> result, String otp,
            bool showErrorMessages, int remainingTime, bool isResending)?
        result,
  }) {
    return inputChanged?.call(
        otp, showErrorMessages, remainingTime, isResending);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        initial,
    TResult Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        inputChanged,
    TResult Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        loading,
    TResult Function(Either<Failure, VerifyOtpEntity> result, String otp,
            bool showErrorMessages, int remainingTime, bool isResending)?
        result,
    required TResult orElse(),
  }) {
    if (inputChanged != null) {
      return inputChanged(otp, showErrorMessages, remainingTime, isResending);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(VerifyOtpInitial value) initial,
    required TResult Function(VerifyOtpInputChanged value) inputChanged,
    required TResult Function(VerifyOtpLoading value) loading,
    required TResult Function(VerifyOtpResult value) result,
  }) {
    return inputChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(VerifyOtpInitial value)? initial,
    TResult? Function(VerifyOtpInputChanged value)? inputChanged,
    TResult? Function(VerifyOtpLoading value)? loading,
    TResult? Function(VerifyOtpResult value)? result,
  }) {
    return inputChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(VerifyOtpInitial value)? initial,
    TResult Function(VerifyOtpInputChanged value)? inputChanged,
    TResult Function(VerifyOtpLoading value)? loading,
    TResult Function(VerifyOtpResult value)? result,
    required TResult orElse(),
  }) {
    if (inputChanged != null) {
      return inputChanged(this);
    }
    return orElse();
  }
}

abstract class VerifyOtpInputChanged implements VerifyOtpState {
  const factory VerifyOtpInputChanged(
      {required final String otp,
      required final bool showErrorMessages,
      final int remainingTime,
      final bool isResending}) = _$VerifyOtpInputChangedImpl;

  @override
  String get otp;
  @override
  bool get showErrorMessages;
  @override
  int get remainingTime;
  @override
  bool get isResending;
  @override
  @JsonKey(ignore: true)
  _$$VerifyOtpInputChangedImplCopyWith<_$VerifyOtpInputChangedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$VerifyOtpLoadingImplCopyWith<$Res>
    implements $VerifyOtpStateCopyWith<$Res> {
  factory _$$VerifyOtpLoadingImplCopyWith(_$VerifyOtpLoadingImpl value,
          $Res Function(_$VerifyOtpLoadingImpl) then) =
      __$$VerifyOtpLoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String otp,
      bool showErrorMessages,
      int remainingTime,
      bool isResending});
}

/// @nodoc
class __$$VerifyOtpLoadingImplCopyWithImpl<$Res>
    extends _$VerifyOtpStateCopyWithImpl<$Res, _$VerifyOtpLoadingImpl>
    implements _$$VerifyOtpLoadingImplCopyWith<$Res> {
  __$$VerifyOtpLoadingImplCopyWithImpl(_$VerifyOtpLoadingImpl _value,
      $Res Function(_$VerifyOtpLoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? otp = null,
    Object? showErrorMessages = null,
    Object? remainingTime = null,
    Object? isResending = null,
  }) {
    return _then(_$VerifyOtpLoadingImpl(
      otp: null == otp
          ? _value.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
      remainingTime: null == remainingTime
          ? _value.remainingTime
          : remainingTime // ignore: cast_nullable_to_non_nullable
              as int,
      isResending: null == isResending
          ? _value.isResending
          : isResending // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$VerifyOtpLoadingImpl implements VerifyOtpLoading {
  const _$VerifyOtpLoadingImpl(
      {required this.otp,
      required this.showErrorMessages,
      this.remainingTime = 0,
      this.isResending = false});

  @override
  final String otp;
  @override
  final bool showErrorMessages;
  @override
  @JsonKey()
  final int remainingTime;
  @override
  @JsonKey()
  final bool isResending;

  @override
  String toString() {
    return 'VerifyOtpState.loading(otp: $otp, showErrorMessages: $showErrorMessages, remainingTime: $remainingTime, isResending: $isResending)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyOtpLoadingImpl &&
            (identical(other.otp, otp) || other.otp == otp) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages) &&
            (identical(other.remainingTime, remainingTime) ||
                other.remainingTime == remainingTime) &&
            (identical(other.isResending, isResending) ||
                other.isResending == isResending));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, otp, showErrorMessages, remainingTime, isResending);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyOtpLoadingImplCopyWith<_$VerifyOtpLoadingImpl> get copyWith =>
      __$$VerifyOtpLoadingImplCopyWithImpl<_$VerifyOtpLoadingImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String otp, bool showErrorMessages,
            int remainingTime, bool isResending)
        initial,
    required TResult Function(String otp, bool showErrorMessages,
            int remainingTime, bool isResending)
        inputChanged,
    required TResult Function(String otp, bool showErrorMessages,
            int remainingTime, bool isResending)
        loading,
    required TResult Function(
            Either<Failure, VerifyOtpEntity> result,
            String otp,
            bool showErrorMessages,
            int remainingTime,
            bool isResending)
        result,
  }) {
    return loading(otp, showErrorMessages, remainingTime, isResending);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        initial,
    TResult? Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        inputChanged,
    TResult? Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        loading,
    TResult? Function(Either<Failure, VerifyOtpEntity> result, String otp,
            bool showErrorMessages, int remainingTime, bool isResending)?
        result,
  }) {
    return loading?.call(otp, showErrorMessages, remainingTime, isResending);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        initial,
    TResult Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        inputChanged,
    TResult Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        loading,
    TResult Function(Either<Failure, VerifyOtpEntity> result, String otp,
            bool showErrorMessages, int remainingTime, bool isResending)?
        result,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(otp, showErrorMessages, remainingTime, isResending);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(VerifyOtpInitial value) initial,
    required TResult Function(VerifyOtpInputChanged value) inputChanged,
    required TResult Function(VerifyOtpLoading value) loading,
    required TResult Function(VerifyOtpResult value) result,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(VerifyOtpInitial value)? initial,
    TResult? Function(VerifyOtpInputChanged value)? inputChanged,
    TResult? Function(VerifyOtpLoading value)? loading,
    TResult? Function(VerifyOtpResult value)? result,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(VerifyOtpInitial value)? initial,
    TResult Function(VerifyOtpInputChanged value)? inputChanged,
    TResult Function(VerifyOtpLoading value)? loading,
    TResult Function(VerifyOtpResult value)? result,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class VerifyOtpLoading implements VerifyOtpState {
  const factory VerifyOtpLoading(
      {required final String otp,
      required final bool showErrorMessages,
      final int remainingTime,
      final bool isResending}) = _$VerifyOtpLoadingImpl;

  @override
  String get otp;
  @override
  bool get showErrorMessages;
  @override
  int get remainingTime;
  @override
  bool get isResending;
  @override
  @JsonKey(ignore: true)
  _$$VerifyOtpLoadingImplCopyWith<_$VerifyOtpLoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$VerifyOtpResultImplCopyWith<$Res>
    implements $VerifyOtpStateCopyWith<$Res> {
  factory _$$VerifyOtpResultImplCopyWith(_$VerifyOtpResultImpl value,
          $Res Function(_$VerifyOtpResultImpl) then) =
      __$$VerifyOtpResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Either<Failure, VerifyOtpEntity> result,
      String otp,
      bool showErrorMessages,
      int remainingTime,
      bool isResending});
}

/// @nodoc
class __$$VerifyOtpResultImplCopyWithImpl<$Res>
    extends _$VerifyOtpStateCopyWithImpl<$Res, _$VerifyOtpResultImpl>
    implements _$$VerifyOtpResultImplCopyWith<$Res> {
  __$$VerifyOtpResultImplCopyWithImpl(
      _$VerifyOtpResultImpl _value, $Res Function(_$VerifyOtpResultImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? result = null,
    Object? otp = null,
    Object? showErrorMessages = null,
    Object? remainingTime = null,
    Object? isResending = null,
  }) {
    return _then(_$VerifyOtpResultImpl(
      null == result
          ? _value.result
          : result // ignore: cast_nullable_to_non_nullable
              as Either<Failure, VerifyOtpEntity>,
      otp: null == otp
          ? _value.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
      remainingTime: null == remainingTime
          ? _value.remainingTime
          : remainingTime // ignore: cast_nullable_to_non_nullable
              as int,
      isResending: null == isResending
          ? _value.isResending
          : isResending // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$VerifyOtpResultImpl implements VerifyOtpResult {
  const _$VerifyOtpResultImpl(this.result,
      {required this.otp,
      required this.showErrorMessages,
      this.remainingTime = 0,
      this.isResending = false});

  @override
  final Either<Failure, VerifyOtpEntity> result;
  @override
  final String otp;
  @override
  final bool showErrorMessages;
  @override
  @JsonKey()
  final int remainingTime;
  @override
  @JsonKey()
  final bool isResending;

  @override
  String toString() {
    return 'VerifyOtpState.result(result: $result, otp: $otp, showErrorMessages: $showErrorMessages, remainingTime: $remainingTime, isResending: $isResending)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyOtpResultImpl &&
            (identical(other.result, result) || other.result == result) &&
            (identical(other.otp, otp) || other.otp == otp) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages) &&
            (identical(other.remainingTime, remainingTime) ||
                other.remainingTime == remainingTime) &&
            (identical(other.isResending, isResending) ||
                other.isResending == isResending));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, result, otp, showErrorMessages, remainingTime, isResending);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyOtpResultImplCopyWith<_$VerifyOtpResultImpl> get copyWith =>
      __$$VerifyOtpResultImplCopyWithImpl<_$VerifyOtpResultImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String otp, bool showErrorMessages,
            int remainingTime, bool isResending)
        initial,
    required TResult Function(String otp, bool showErrorMessages,
            int remainingTime, bool isResending)
        inputChanged,
    required TResult Function(String otp, bool showErrorMessages,
            int remainingTime, bool isResending)
        loading,
    required TResult Function(
            Either<Failure, VerifyOtpEntity> result,
            String otp,
            bool showErrorMessages,
            int remainingTime,
            bool isResending)
        result,
  }) {
    return result(
        this.result, otp, showErrorMessages, remainingTime, isResending);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        initial,
    TResult? Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        inputChanged,
    TResult? Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        loading,
    TResult? Function(Either<Failure, VerifyOtpEntity> result, String otp,
            bool showErrorMessages, int remainingTime, bool isResending)?
        result,
  }) {
    return result?.call(
        this.result, otp, showErrorMessages, remainingTime, isResending);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        initial,
    TResult Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        inputChanged,
    TResult Function(String otp, bool showErrorMessages, int remainingTime,
            bool isResending)?
        loading,
    TResult Function(Either<Failure, VerifyOtpEntity> result, String otp,
            bool showErrorMessages, int remainingTime, bool isResending)?
        result,
    required TResult orElse(),
  }) {
    if (result != null) {
      return result(
          this.result, otp, showErrorMessages, remainingTime, isResending);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(VerifyOtpInitial value) initial,
    required TResult Function(VerifyOtpInputChanged value) inputChanged,
    required TResult Function(VerifyOtpLoading value) loading,
    required TResult Function(VerifyOtpResult value) result,
  }) {
    return result(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(VerifyOtpInitial value)? initial,
    TResult? Function(VerifyOtpInputChanged value)? inputChanged,
    TResult? Function(VerifyOtpLoading value)? loading,
    TResult? Function(VerifyOtpResult value)? result,
  }) {
    return result?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(VerifyOtpInitial value)? initial,
    TResult Function(VerifyOtpInputChanged value)? inputChanged,
    TResult Function(VerifyOtpLoading value)? loading,
    TResult Function(VerifyOtpResult value)? result,
    required TResult orElse(),
  }) {
    if (result != null) {
      return result(this);
    }
    return orElse();
  }
}

abstract class VerifyOtpResult implements VerifyOtpState {
  const factory VerifyOtpResult(final Either<Failure, VerifyOtpEntity> result,
      {required final String otp,
      required final bool showErrorMessages,
      final int remainingTime,
      final bool isResending}) = _$VerifyOtpResultImpl;

  Either<Failure, VerifyOtpEntity> get result;
  @override
  String get otp;
  @override
  bool get showErrorMessages;
  @override
  int get remainingTime;
  @override
  bool get isResending;
  @override
  @JsonKey(ignore: true)
  _$$VerifyOtpResultImplCopyWith<_$VerifyOtpResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
