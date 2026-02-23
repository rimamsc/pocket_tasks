import 'package:get_it/get_it.dart' hide FactoryFunc, FactoryFuncParam, DisposingFunc;

import 'di.dart';

/// GetIt-based implementation of the DI interface.
class AppDI implements DI {
  final GetIt _getIt = GetIt.instance..allowReassignment = true;

  @override
  T get<T extends Object>({String? instanceName}) =>
      _getIt.get(instanceName: instanceName);

  @override
  T getWithParam<T extends Object, P>(P param, {String? instanceName}) =>
      _getIt.get(instanceName: instanceName, param1: param);

  @override
  void registerFactory<T extends Object>(
    FactoryFunc<T> factoryFunc, {
    String? instanceName,
  }) {
    _getIt.registerFactory(factoryFunc, instanceName: instanceName);
  }

  @override
  void registerFactoryParam<T extends Object, P1>(
    FactoryFuncParam<T, P1> factoryFuncParam, {
    String? instanceName,
  }) {
    _getIt.registerFactoryParam<T, P1, void>(
      (P1 p1, _) => factoryFuncParam(p1),
      instanceName: instanceName,
    );
  }

  @override
  void registerSingleton<T extends Object>(
    T instance, {
    String? instanceName,
    DisposingFunc<T>? dispose,
  }) {
    _getIt.registerSingleton(
      instance,
      instanceName: instanceName,
      dispose: dispose,
    );
  }

  @override
  void registerLazySingleton<T extends Object>(
    FactoryFunc<T> factoryFunc, {
    String? instanceName,
    DisposingFunc<T>? dispose,
  }) {
    _getIt.registerLazySingleton(
      factoryFunc,
      instanceName: instanceName,
      dispose: dispose,
    );
  }

  @override
  T call<T extends Object>({String? instanceName}) =>
      get(instanceName: instanceName);

  @override
  bool isRegistered<T extends Object>({String? instanceName}) =>
      _getIt.isRegistered<T>(instanceName: instanceName);

  @override
  void unregister<T extends Object>({String? instanceName}) =>
      _getIt.unregister<T>(instanceName: instanceName);

  @override
  Future<void> reset() => _getIt.reset();
}
