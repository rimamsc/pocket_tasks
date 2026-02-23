// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'verification_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$VerificationState {
  String get code => throw _privateConstructorUsedError;
  bool get showErrorMessages => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String code, bool showErrorMessages) initial,
    required TResult Function(String code, bool showErrorMessages) inputChanged,
    required TResult Function(String code, bool showErrorMessages) loading,
    required TResult Function(
            Either<Failure, Unit> result, String code, bool showErrorMessages)
        result,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String code, bool showErrorMessages)? initial,
    TResult? Function(String code, bool showErrorMessages)? inputChanged,
    TResult? Function(String code, bool showErrorMessages)? loading,
    TResult? Function(
            Either<Failure, Unit> result, String code, bool showErrorMessages)?
        result,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String code, bool showErrorMessages)? initial,
    TResult Function(String code, bool showErrorMessages)? inputChanged,
    TResult Function(String code, bool showErrorMessages)? loading,
    TResult Function(
            Either<Failure, Unit> result, String code, bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(VerificationInitial value) initial,
    required TResult Function(VerificationInputChanged value) inputChanged,
    required TResult Function(VerificationLoading value) loading,
    required TResult Function(VerificationResult value) result,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(VerificationInitial value)? initial,
    TResult? Function(VerificationInputChanged value)? inputChanged,
    TResult? Function(VerificationLoading value)? loading,
    TResult? Function(VerificationResult value)? result,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(VerificationInitial value)? initial,
    TResult Function(VerificationInputChanged value)? inputChanged,
    TResult Function(VerificationLoading value)? loading,
    TResult Function(VerificationResult value)? result,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $VerificationStateCopyWith<VerificationState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VerificationStateCopyWith<$Res> {
  factory $VerificationStateCopyWith(
          VerificationState value, $Res Function(VerificationState) then) =
      _$VerificationStateCopyWithImpl<$Res, VerificationState>;
  @useResult
  $Res call({String code, bool showErrorMessages});
}

/// @nodoc
class _$VerificationStateCopyWithImpl<$Res, $Val extends VerificationState>
    implements $VerificationStateCopyWith<$Res> {
  _$VerificationStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_value.copyWith(
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VerificationInitialImplCopyWith<$Res>
    implements $VerificationStateCopyWith<$Res> {
  factory _$$VerificationInitialImplCopyWith(_$VerificationInitialImpl value,
          $Res Function(_$VerificationInitialImpl) then) =
      __$$VerificationInitialImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String code, bool showErrorMessages});
}

/// @nodoc
class __$$VerificationInitialImplCopyWithImpl<$Res>
    extends _$VerificationStateCopyWithImpl<$Res, _$VerificationInitialImpl>
    implements _$$VerificationInitialImplCopyWith<$Res> {
  __$$VerificationInitialImplCopyWithImpl(_$VerificationInitialImpl _value,
      $Res Function(_$VerificationInitialImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_$VerificationInitialImpl(
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$VerificationInitialImpl implements VerificationInitial {
  const _$VerificationInitialImpl(
      {this.code = '', this.showErrorMessages = false});

  @override
  @JsonKey()
  final String code;
  @override
  @JsonKey()
  final bool showErrorMessages;

  @override
  String toString() {
    return 'VerificationState.initial(code: $code, showErrorMessages: $showErrorMessages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerificationInitialImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code, showErrorMessages);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VerificationInitialImplCopyWith<_$VerificationInitialImpl> get copyWith =>
      __$$VerificationInitialImplCopyWithImpl<_$VerificationInitialImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String code, bool showErrorMessages) initial,
    required TResult Function(String code, bool showErrorMessages) inputChanged,
    required TResult Function(String code, bool showErrorMessages) loading,
    required TResult Function(
            Either<Failure, Unit> result, String code, bool showErrorMessages)
        result,
  }) {
    return initial(code, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String code, bool showErrorMessages)? initial,
    TResult? Function(String code, bool showErrorMessages)? inputChanged,
    TResult? Function(String code, bool showErrorMessages)? loading,
    TResult? Function(
            Either<Failure, Unit> result, String code, bool showErrorMessages)?
        result,
  }) {
    return initial?.call(code, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String code, bool showErrorMessages)? initial,
    TResult Function(String code, bool showErrorMessages)? inputChanged,
    TResult Function(String code, bool showErrorMessages)? loading,
    TResult Function(
            Either<Failure, Unit> result, String code, bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(code, showErrorMessages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(VerificationInitial value) initial,
    required TResult Function(VerificationInputChanged value) inputChanged,
    required TResult Function(VerificationLoading value) loading,
    required TResult Function(VerificationResult value) result,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(VerificationInitial value)? initial,
    TResult? Function(VerificationInputChanged value)? inputChanged,
    TResult? Function(VerificationLoading value)? loading,
    TResult? Function(VerificationResult value)? result,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(VerificationInitial value)? initial,
    TResult Function(VerificationInputChanged value)? inputChanged,
    TResult Function(VerificationLoading value)? loading,
    TResult Function(VerificationResult value)? result,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class VerificationInitial implements VerificationState {
  const factory VerificationInitial(
      {final String code,
      final bool showErrorMessages}) = _$VerificationInitialImpl;

  @override
  String get code;
  @override
  bool get showErrorMessages;
  @override
  @JsonKey(ignore: true)
  _$$VerificationInitialImplCopyWith<_$VerificationInitialImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$VerificationInputChangedImplCopyWith<$Res>
    implements $VerificationStateCopyWith<$Res> {
  factory _$$VerificationInputChangedImplCopyWith(
          _$VerificationInputChangedImpl value,
          $Res Function(_$VerificationInputChangedImpl) then) =
      __$$VerificationInputChangedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String code, bool showErrorMessages});
}

/// @nodoc
class __$$VerificationInputChangedImplCopyWithImpl<$Res>
    extends _$VerificationStateCopyWithImpl<$Res,
        _$VerificationInputChangedImpl>
    implements _$$VerificationInputChangedImplCopyWith<$Res> {
  __$$VerificationInputChangedImplCopyWithImpl(
      _$VerificationInputChangedImpl _value,
      $Res Function(_$VerificationInputChangedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_$VerificationInputChangedImpl(
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$VerificationInputChangedImpl implements VerificationInputChanged {
  const _$VerificationInputChangedImpl(
      {required this.code, required this.showErrorMessages});

  @override
  final String code;
  @override
  final bool showErrorMessages;

  @override
  String toString() {
    return 'VerificationState.inputChanged(code: $code, showErrorMessages: $showErrorMessages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerificationInputChangedImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code, showErrorMessages);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VerificationInputChangedImplCopyWith<_$VerificationInputChangedImpl>
      get copyWith => __$$VerificationInputChangedImplCopyWithImpl<
          _$VerificationInputChangedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String code, bool showErrorMessages) initial,
    required TResult Function(String code, bool showErrorMessages) inputChanged,
    required TResult Function(String code, bool showErrorMessages) loading,
    required TResult Function(
            Either<Failure, Unit> result, String code, bool showErrorMessages)
        result,
  }) {
    return inputChanged(code, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String code, bool showErrorMessages)? initial,
    TResult? Function(String code, bool showErrorMessages)? inputChanged,
    TResult? Function(String code, bool showErrorMessages)? loading,
    TResult? Function(
            Either<Failure, Unit> result, String code, bool showErrorMessages)?
        result,
  }) {
    return inputChanged?.call(code, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String code, bool showErrorMessages)? initial,
    TResult Function(String code, bool showErrorMessages)? inputChanged,
    TResult Function(String code, bool showErrorMessages)? loading,
    TResult Function(
            Either<Failure, Unit> result, String code, bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) {
    if (inputChanged != null) {
      return inputChanged(code, showErrorMessages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(VerificationInitial value) initial,
    required TResult Function(VerificationInputChanged value) inputChanged,
    required TResult Function(VerificationLoading value) loading,
    required TResult Function(VerificationResult value) result,
  }) {
    return inputChanged(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(VerificationInitial value)? initial,
    TResult? Function(VerificationInputChanged value)? inputChanged,
    TResult? Function(VerificationLoading value)? loading,
    TResult? Function(VerificationResult value)? result,
  }) {
    return inputChanged?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(VerificationInitial value)? initial,
    TResult Function(VerificationInputChanged value)? inputChanged,
    TResult Function(VerificationLoading value)? loading,
    TResult Function(VerificationResult value)? result,
    required TResult orElse(),
  }) {
    if (inputChanged != null) {
      return inputChanged(this);
    }
    return orElse();
  }
}

abstract class VerificationInputChanged implements VerificationState {
  const factory VerificationInputChanged(
      {required final String code,
      required final bool showErrorMessages}) = _$VerificationInputChangedImpl;

  @override
  String get code;
  @override
  bool get showErrorMessages;
  @override
  @JsonKey(ignore: true)
  _$$VerificationInputChangedImplCopyWith<_$VerificationInputChangedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$VerificationLoadingImplCopyWith<$Res>
    implements $VerificationStateCopyWith<$Res> {
  factory _$$VerificationLoadingImplCopyWith(_$VerificationLoadingImpl value,
          $Res Function(_$VerificationLoadingImpl) then) =
      __$$VerificationLoadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String code, bool showErrorMessages});
}

/// @nodoc
class __$$VerificationLoadingImplCopyWithImpl<$Res>
    extends _$VerificationStateCopyWithImpl<$Res, _$VerificationLoadingImpl>
    implements _$$VerificationLoadingImplCopyWith<$Res> {
  __$$VerificationLoadingImplCopyWithImpl(_$VerificationLoadingImpl _value,
      $Res Function(_$VerificationLoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_$VerificationLoadingImpl(
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$VerificationLoadingImpl implements VerificationLoading {
  const _$VerificationLoadingImpl(
      {required this.code, required this.showErrorMessages});

  @override
  final String code;
  @override
  final bool showErrorMessages;

  @override
  String toString() {
    return 'VerificationState.loading(code: $code, showErrorMessages: $showErrorMessages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerificationLoadingImpl &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code, showErrorMessages);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VerificationLoadingImplCopyWith<_$VerificationLoadingImpl> get copyWith =>
      __$$VerificationLoadingImplCopyWithImpl<_$VerificationLoadingImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String code, bool showErrorMessages) initial,
    required TResult Function(String code, bool showErrorMessages) inputChanged,
    required TResult Function(String code, bool showErrorMessages) loading,
    required TResult Function(
            Either<Failure, Unit> result, String code, bool showErrorMessages)
        result,
  }) {
    return loading(code, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String code, bool showErrorMessages)? initial,
    TResult? Function(String code, bool showErrorMessages)? inputChanged,
    TResult? Function(String code, bool showErrorMessages)? loading,
    TResult? Function(
            Either<Failure, Unit> result, String code, bool showErrorMessages)?
        result,
  }) {
    return loading?.call(code, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String code, bool showErrorMessages)? initial,
    TResult Function(String code, bool showErrorMessages)? inputChanged,
    TResult Function(String code, bool showErrorMessages)? loading,
    TResult Function(
            Either<Failure, Unit> result, String code, bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(code, showErrorMessages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(VerificationInitial value) initial,
    required TResult Function(VerificationInputChanged value) inputChanged,
    required TResult Function(VerificationLoading value) loading,
    required TResult Function(VerificationResult value) result,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(VerificationInitial value)? initial,
    TResult? Function(VerificationInputChanged value)? inputChanged,
    TResult? Function(VerificationLoading value)? loading,
    TResult? Function(VerificationResult value)? result,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(VerificationInitial value)? initial,
    TResult Function(VerificationInputChanged value)? inputChanged,
    TResult Function(VerificationLoading value)? loading,
    TResult Function(VerificationResult value)? result,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class VerificationLoading implements VerificationState {
  const factory VerificationLoading(
      {required final String code,
      required final bool showErrorMessages}) = _$VerificationLoadingImpl;

  @override
  String get code;
  @override
  bool get showErrorMessages;
  @override
  @JsonKey(ignore: true)
  _$$VerificationLoadingImplCopyWith<_$VerificationLoadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$VerificationResultImplCopyWith<$Res>
    implements $VerificationStateCopyWith<$Res> {
  factory _$$VerificationResultImplCopyWith(_$VerificationResultImpl value,
          $Res Function(_$VerificationResultImpl) then) =
      __$$VerificationResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Either<Failure, Unit> result, String code, bool showErrorMessages});
}

/// @nodoc
class __$$VerificationResultImplCopyWithImpl<$Res>
    extends _$VerificationStateCopyWithImpl<$Res, _$VerificationResultImpl>
    implements _$$VerificationResultImplCopyWith<$Res> {
  __$$VerificationResultImplCopyWithImpl(_$VerificationResultImpl _value,
      $Res Function(_$VerificationResultImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? result = null,
    Object? code = null,
    Object? showErrorMessages = null,
  }) {
    return _then(_$VerificationResultImpl(
      null == result
          ? _value.result
          : result // ignore: cast_nullable_to_non_nullable
              as Either<Failure, Unit>,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      showErrorMessages: null == showErrorMessages
          ? _value.showErrorMessages
          : showErrorMessages // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$VerificationResultImpl implements VerificationResult {
  const _$VerificationResultImpl(this.result,
      {required this.code, required this.showErrorMessages});

  @override
  final Either<Failure, Unit> result;
  @override
  final String code;
  @override
  final bool showErrorMessages;

  @override
  String toString() {
    return 'VerificationState.result(result: $result, code: $code, showErrorMessages: $showErrorMessages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerificationResultImpl &&
            (identical(other.result, result) || other.result == result) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.showErrorMessages, showErrorMessages) ||
                other.showErrorMessages == showErrorMessages));
  }

  @override
  int get hashCode => Object.hash(runtimeType, result, code, showErrorMessages);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VerificationResultImplCopyWith<_$VerificationResultImpl> get copyWith =>
      __$$VerificationResultImplCopyWithImpl<_$VerificationResultImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String code, bool showErrorMessages) initial,
    required TResult Function(String code, bool showErrorMessages) inputChanged,
    required TResult Function(String code, bool showErrorMessages) loading,
    required TResult Function(
            Either<Failure, Unit> result, String code, bool showErrorMessages)
        result,
  }) {
    return result(this.result, code, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String code, bool showErrorMessages)? initial,
    TResult? Function(String code, bool showErrorMessages)? inputChanged,
    TResult? Function(String code, bool showErrorMessages)? loading,
    TResult? Function(
            Either<Failure, Unit> result, String code, bool showErrorMessages)?
        result,
  }) {
    return result?.call(this.result, code, showErrorMessages);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String code, bool showErrorMessages)? initial,
    TResult Function(String code, bool showErrorMessages)? inputChanged,
    TResult Function(String code, bool showErrorMessages)? loading,
    TResult Function(
            Either<Failure, Unit> result, String code, bool showErrorMessages)?
        result,
    required TResult orElse(),
  }) {
    if (result != null) {
      return result(this.result, code, showErrorMessages);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(VerificationInitial value) initial,
    required TResult Function(VerificationInputChanged value) inputChanged,
    required TResult Function(VerificationLoading value) loading,
    required TResult Function(VerificationResult value) result,
  }) {
    return result(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(VerificationInitial value)? initial,
    TResult? Function(VerificationInputChanged value)? inputChanged,
    TResult? Function(VerificationLoading value)? loading,
    TResult? Function(VerificationResult value)? result,
  }) {
    return result?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(VerificationInitial value)? initial,
    TResult Function(VerificationInputChanged value)? inputChanged,
    TResult Function(VerificationLoading value)? loading,
    TResult Function(VerificationResult value)? result,
    required TResult orElse(),
  }) {
    if (result != null) {
      return result(this);
    }
    return orElse();
  }
}

abstract class VerificationResult implements VerificationState {
  const factory VerificationResult(final Either<Failure, Unit> result,
      {required final String code,
      required final bool showErrorMessages}) = _$VerificationResultImpl;

  Either<Failure, Unit> get result;
  @override
  String get code;
  @override
  bool get showErrorMessages;
  @override
  @JsonKey(ignore: true)
  _$$VerificationResultImplCopyWith<_$VerificationResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
