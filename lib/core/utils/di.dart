import 'dart:async';

/// Factory function type definition.
typedef FactoryFunc<T> = T Function();

/// Factory function with parameter type definition.
typedef FactoryFuncParam<T, P1> = T Function(P1 param1);

/// Disposing function type definition.
typedef DisposingFunc<T> = FutureOr<void> Function(T param);

/// Abstract dependency injection interface.
abstract class DI {
  /// Gets an instance by type.
  T call<T extends Object>({String? instanceName});

  /// Gets an instance by type.
  T get<T extends Object>({String? instanceName});

  /// Gets an instance with a parameter.
  T getWithParam<T extends Object, P>(P param, {String? instanceName});

  /// Registers a factory that creates a new instance each time.
  void registerFactory<T extends Object>(
    FactoryFunc<T> factoryFunc, {
    String? instanceName,
  });

  /// Registers a factory with a parameter.
  void registerFactoryParam<T extends Object, P1>(
    FactoryFuncParam<T, P1> factoryFunc, {
    String? instanceName,
  });

  /// Registers a singleton instance.
  void registerSingleton<T extends Object>(
    T instance, {
    String? instanceName,
    DisposingFunc<T>? dispose,
  });

  /// Registers a lazy singleton.
  void registerLazySingleton<T extends Object>(
    FactoryFunc<T> factoryFunc, {
    String? instanceName,
    DisposingFunc<T>? dispose,
  });

  /// Checks if an instance is registered.
  bool isRegistered<T extends Object>({String? instanceName});

  /// Unregisters an instance.
  void unregister<T extends Object>({String? instanceName});

  /// Resets all registrations.
  Future<void> reset();
}
