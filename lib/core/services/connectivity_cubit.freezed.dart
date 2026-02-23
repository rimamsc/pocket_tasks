// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'connectivity_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ConnectivityState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checking,
    required TResult Function(bool isConnected, bool startedWithoutInternet)
        checked,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checking,
    TResult? Function(bool isConnected, bool startedWithoutInternet)? checked,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checking,
    TResult Function(bool isConnected, bool startedWithoutInternet)? checked,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectivityInitial value) initial,
    required TResult Function(ConnectivityChecking value) checking,
    required TResult Function(ConnectivityChecked value) checked,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectivityInitial value)? initial,
    TResult? Function(ConnectivityChecking value)? checking,
    TResult? Function(ConnectivityChecked value)? checked,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectivityInitial value)? initial,
    TResult Function(ConnectivityChecking value)? checking,
    TResult Function(ConnectivityChecked value)? checked,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConnectivityStateCopyWith<$Res> {
  factory $ConnectivityStateCopyWith(
          ConnectivityState value, $Res Function(ConnectivityState) then) =
      _$ConnectivityStateCopyWithImpl<$Res, ConnectivityState>;
}

/// @nodoc
class _$ConnectivityStateCopyWithImpl<$Res, $Val extends ConnectivityState>
    implements $ConnectivityStateCopyWith<$Res> {
  _$ConnectivityStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$ConnectivityInitialImplCopyWith<$Res> {
  factory _$$ConnectivityInitialImplCopyWith(_$ConnectivityInitialImpl value,
          $Res Function(_$ConnectivityInitialImpl) then) =
      __$$ConnectivityInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ConnectivityInitialImplCopyWithImpl<$Res>
    extends _$ConnectivityStateCopyWithImpl<$Res, _$ConnectivityInitialImpl>
    implements _$$ConnectivityInitialImplCopyWith<$Res> {
  __$$ConnectivityInitialImplCopyWithImpl(_$ConnectivityInitialImpl _value,
      $Res Function(_$ConnectivityInitialImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$ConnectivityInitialImpl implements ConnectivityInitial {
  const _$ConnectivityInitialImpl();

  @override
  String toString() {
    return 'ConnectivityState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConnectivityInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checking,
    required TResult Function(bool isConnected, bool startedWithoutInternet)
        checked,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checking,
    TResult? Function(bool isConnected, bool startedWithoutInternet)? checked,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checking,
    TResult Function(bool isConnected, bool startedWithoutInternet)? checked,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectivityInitial value) initial,
    required TResult Function(ConnectivityChecking value) checking,
    required TResult Function(ConnectivityChecked value) checked,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectivityInitial value)? initial,
    TResult? Function(ConnectivityChecking value)? checking,
    TResult? Function(ConnectivityChecked value)? checked,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectivityInitial value)? initial,
    TResult Function(ConnectivityChecking value)? checking,
    TResult Function(ConnectivityChecked value)? checked,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class ConnectivityInitial implements ConnectivityState {
  const factory ConnectivityInitial() = _$ConnectivityInitialImpl;
}

/// @nodoc
abstract class _$$ConnectivityCheckingImplCopyWith<$Res> {
  factory _$$ConnectivityCheckingImplCopyWith(_$ConnectivityCheckingImpl value,
          $Res Function(_$ConnectivityCheckingImpl) then) =
      __$$ConnectivityCheckingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ConnectivityCheckingImplCopyWithImpl<$Res>
    extends _$ConnectivityStateCopyWithImpl<$Res, _$ConnectivityCheckingImpl>
    implements _$$ConnectivityCheckingImplCopyWith<$Res> {
  __$$ConnectivityCheckingImplCopyWithImpl(_$ConnectivityCheckingImpl _value,
      $Res Function(_$ConnectivityCheckingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$ConnectivityCheckingImpl implements ConnectivityChecking {
  const _$ConnectivityCheckingImpl();

  @override
  String toString() {
    return 'ConnectivityState.checking()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConnectivityCheckingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checking,
    required TResult Function(bool isConnected, bool startedWithoutInternet)
        checked,
  }) {
    return checking();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checking,
    TResult? Function(bool isConnected, bool startedWithoutInternet)? checked,
  }) {
    return checking?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checking,
    TResult Function(bool isConnected, bool startedWithoutInternet)? checked,
    required TResult orElse(),
  }) {
    if (checking != null) {
      return checking();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectivityInitial value) initial,
    required TResult Function(ConnectivityChecking value) checking,
    required TResult Function(ConnectivityChecked value) checked,
  }) {
    return checking(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectivityInitial value)? initial,
    TResult? Function(ConnectivityChecking value)? checking,
    TResult? Function(ConnectivityChecked value)? checked,
  }) {
    return checking?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectivityInitial value)? initial,
    TResult Function(ConnectivityChecking value)? checking,
    TResult Function(ConnectivityChecked value)? checked,
    required TResult orElse(),
  }) {
    if (checking != null) {
      return checking(this);
    }
    return orElse();
  }
}

abstract class ConnectivityChecking implements ConnectivityState {
  const factory ConnectivityChecking() = _$ConnectivityCheckingImpl;
}

/// @nodoc
abstract class _$$ConnectivityCheckedImplCopyWith<$Res> {
  factory _$$ConnectivityCheckedImplCopyWith(_$ConnectivityCheckedImpl value,
          $Res Function(_$ConnectivityCheckedImpl) then) =
      __$$ConnectivityCheckedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({bool isConnected, bool startedWithoutInternet});
}

/// @nodoc
class __$$ConnectivityCheckedImplCopyWithImpl<$Res>
    extends _$ConnectivityStateCopyWithImpl<$Res, _$ConnectivityCheckedImpl>
    implements _$$ConnectivityCheckedImplCopyWith<$Res> {
  __$$ConnectivityCheckedImplCopyWithImpl(_$ConnectivityCheckedImpl _value,
      $Res Function(_$ConnectivityCheckedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isConnected = null,
    Object? startedWithoutInternet = null,
  }) {
    return _then(_$ConnectivityCheckedImpl(
      isConnected: null == isConnected
          ? _value.isConnected
          : isConnected // ignore: cast_nullable_to_non_nullable
              as bool,
      startedWithoutInternet: null == startedWithoutInternet
          ? _value.startedWithoutInternet
          : startedWithoutInternet // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$ConnectivityCheckedImpl implements ConnectivityChecked {
  const _$ConnectivityCheckedImpl(
      {required this.isConnected, this.startedWithoutInternet = false});

  @override
  final bool isConnected;
  @override
  @JsonKey()
  final bool startedWithoutInternet;

  @override
  String toString() {
    return 'ConnectivityState.checked(isConnected: $isConnected, startedWithoutInternet: $startedWithoutInternet)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConnectivityCheckedImpl &&
            (identical(other.isConnected, isConnected) ||
                other.isConnected == isConnected) &&
            (identical(other.startedWithoutInternet, startedWithoutInternet) ||
                other.startedWithoutInternet == startedWithoutInternet));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, isConnected, startedWithoutInternet);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ConnectivityCheckedImplCopyWith<_$ConnectivityCheckedImpl> get copyWith =>
      __$$ConnectivityCheckedImplCopyWithImpl<_$ConnectivityCheckedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() checking,
    required TResult Function(bool isConnected, bool startedWithoutInternet)
        checked,
  }) {
    return checked(isConnected, startedWithoutInternet);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? checking,
    TResult? Function(bool isConnected, bool startedWithoutInternet)? checked,
  }) {
    return checked?.call(isConnected, startedWithoutInternet);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? checking,
    TResult Function(bool isConnected, bool startedWithoutInternet)? checked,
    required TResult orElse(),
  }) {
    if (checked != null) {
      return checked(isConnected, startedWithoutInternet);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ConnectivityInitial value) initial,
    required TResult Function(ConnectivityChecking value) checking,
    required TResult Function(ConnectivityChecked value) checked,
  }) {
    return checked(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ConnectivityInitial value)? initial,
    TResult? Function(ConnectivityChecking value)? checking,
    TResult? Function(ConnectivityChecked value)? checked,
  }) {
    return checked?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ConnectivityInitial value)? initial,
    TResult Function(ConnectivityChecking value)? checking,
    TResult Function(ConnectivityChecked value)? checked,
    required TResult orElse(),
  }) {
    if (checked != null) {
      return checked(this);
    }
    return orElse();
  }
}

abstract class ConnectivityChecked implements ConnectivityState {
  const factory ConnectivityChecked(
      {required final bool isConnected,
      final bool startedWithoutInternet}) = _$ConnectivityCheckedImpl;

  bool get isConnected;
  bool get startedWithoutInternet;
  @JsonKey(ignore: true)
  _$$ConnectivityCheckedImplCopyWith<_$ConnectivityCheckedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
