import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Abstract interface for user session information.
abstract class UserSessionInformation {
  /// Gets the current authentication token.
  String? get token;

  /// Gets the refresh token.
  String? get refreshToken;

  /// Gets the user ID.
  String? get userId;

  /// Checks if user is authenticated.
  bool get isAuthenticated;

  /// Gets the remembered email (for "Remember Me" feature).
  String? get rememberedEmail;

  /// Gets whether biometric login is enabled.
  bool get isBiometricEnabled;

  /// Gets whether onboarding has been completed.
  /// This persists across app restarts - user only sees onboarding once.
  bool get isOnboardingCompleted;

  /// Gets the session timeout in minutes.
  int get sessionTimeoutMinutes;

  /// Sets the session timeout in minutes.
  void setSessionTimeout(int minutes);

  /// Saves authentication tokens.
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  });

  /// Saves user ID.
  Future<void> saveUserId(String userId);

  /// Saves the remembered email for "Remember Me" feature.
  Future<void> saveRememberedEmail(String email);

  /// Clears the remembered email.
  Future<void> clearRememberedEmail();

  /// Saves credentials for biometric login.
  Future<void> saveBiometricCredentials({
    required String email,
    required String password,
  });

  /// Gets credentials for biometric login.
  Future<({String email, String password})?> getBiometricCredentials();

  /// Clears biometric credentials and disables biometric login.
  Future<void> clearBiometricCredentials();

  /// Sets whether biometric login is enabled.
  Future<void> setBiometricEnabled(bool enabled);

  /// Marks onboarding as completed. This persists across app restarts.
  Future<void> setOnboardingCompleted();

  /// Clears all session data.
  Future<void> clear();

  /// Loads session from storage.
  Future<void> load();
}

/// Default implementation of UserSessionInformation.
/// Default session timeout in minutes.
const int kDefaultSessionTimeoutMinutes = 3;

class DefaultUserSessionInformation implements UserSessionInformation {
  DefaultUserSessionInformation(this._storage);

  final FlutterSecureStorage _storage;

  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _userIdKey = 'user_id';
  static const String _rememberedEmailKey = 'remembered_email';
  static const String _biometricEmailKey = 'biometric_email';
  static const String _biometricPasswordKey = 'biometric_password';
  static const String _biometricEnabledKey = 'biometric_enabled';
  static const String _onboardingCompletedKey = 'onboarding_completed';

  String? _token;
  String? _refreshToken;
  String? _userId;
  String? _rememberedEmail;
  bool _isBiometricEnabled = false;
  bool _isOnboardingCompleted = false;
  int _sessionTimeoutMinutes = kDefaultSessionTimeoutMinutes;

  @override
  String? get token => _token;

  @override
  String? get refreshToken => _refreshToken;

  @override
  String? get userId => _userId;

  @override
  String? get rememberedEmail => _rememberedEmail;

  @override
  bool get isBiometricEnabled => _isBiometricEnabled;

  @override
  bool get isOnboardingCompleted => _isOnboardingCompleted;

  @override
  int get sessionTimeoutMinutes => _sessionTimeoutMinutes;

  @override
  void setSessionTimeout(int minutes) {
    _sessionTimeoutMinutes = minutes > 0 ? minutes : kDefaultSessionTimeoutMinutes;
  }

  @override
  bool get isAuthenticated => _token != null && _token!.isNotEmpty;

  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    _token = accessToken;
    _refreshToken = refreshToken;
    // Note: Tokens are intentionally NOT persisted to storage.
    // This ensures the user is logged out when the app is killed/cleared.
    // Biometric login is still available as it stores credentials separately
    // and re-authenticates via the login API.
  }

  @override
  Future<void> saveUserId(String userId) async {
    _userId = userId;
    // Note: User ID is not persisted - it's session-specific data
  }

  @override
  Future<void> saveRememberedEmail(String email) async {
    _rememberedEmail = email;
    try {
      await _storage.write(key: _rememberedEmailKey, value: email);
    } catch (_) {
      // Storage write failed
    }
  }

  @override
  Future<void> clearRememberedEmail() async {
    _rememberedEmail = null;
    try {
      await _storage.delete(key: _rememberedEmailKey);
    } catch (_) {
      // Storage delete failed
    }
  }

  @override
  Future<void> saveBiometricCredentials({
    required String email,
    required String password,
  }) async {
    try {
      await _storage.write(key: _biometricEmailKey, value: email);
      await _storage.write(key: _biometricPasswordKey, value: password);
      await setBiometricEnabled(true);
    } catch (_) {
      // Storage write failed - biometric login won't persist
    }
  }

  @override
  Future<({String email, String password})?> getBiometricCredentials() async {
    try {
      final String? email = await _storage.read(key: _biometricEmailKey);
      final String? password = await _storage.read(key: _biometricPasswordKey);
      if (email != null && password != null) {
        return (email: email, password: password);
      }
    } catch (_) {
      // Storage read failed
    }
    return null;
  }

  @override
  Future<void> clearBiometricCredentials() async {
    _isBiometricEnabled = false;
    try {
      await _storage.delete(key: _biometricEmailKey);
      await _storage.delete(key: _biometricPasswordKey);
      await _storage.delete(key: _biometricEnabledKey);
    } catch (_) {
      // Storage delete failed
    }
  }

  @override
  Future<void> setBiometricEnabled(bool enabled) async {
    _isBiometricEnabled = enabled;
    try {
      await _storage.write(key: _biometricEnabledKey, value: enabled.toString());
    } catch (_) {
      // Storage write failed
    }
  }

  @override
  Future<void> setOnboardingCompleted() async {
    _isOnboardingCompleted = true;
    try {
      await _storage.write(key: _onboardingCompletedKey, value: 'true');
    } catch (_) {
      // Storage write failed - onboarding will show again on next app start
    }
  }

  @override
  Future<void> clear() async {
    _token = null;
    _refreshToken = null;
    _userId = null;
    // Note: We don't clear remembered email or biometric settings on logout
    // Tokens are not persisted to storage, so no need to delete them
  }

  @override
  Future<void> load() async {
    // Tokens are not persisted to storage (for security - logout on app kill)
    // Only load settings that should persist across app restarts
    _token = null;
    _refreshToken = null;
    _userId = null;

    try {
      // Use timeout to prevent app from hanging if secure storage is slow
      // This can happen on first launch when Android KeyStore is initializing
      await _loadWithTimeout();
    } catch (e) {
      // Handle secure storage failures gracefully
      _rememberedEmail = null;
      _isBiometricEnabled = false;
      _isOnboardingCompleted = false;
    }
  }

  /// Loads session data with a timeout to prevent hanging on first launch.
  Future<void> _loadWithTimeout() async {
    const Duration timeout = Duration(seconds: 10);

    try {
      // Clean up any previously stored tokens (migration from old behavior)
      // Run these in parallel with timeout to speed up initialization
      await Future.wait<void>(<Future<void>>[
        _storage.delete(key: _accessTokenKey).timeout(timeout, onTimeout: () {}),
        _storage.delete(key: _refreshTokenKey).timeout(timeout, onTimeout: () {}),
        _storage.delete(key: _userIdKey).timeout(timeout, onTimeout: () {}),
      ]);

      // Load settings that should persist (with timeout protection)
      final List<String?> results = await Future.wait<String?>(<Future<String?>>[
        _storage.read(key: _rememberedEmailKey).timeout(timeout, onTimeout: () => null),
        _storage.read(key: _biometricEnabledKey).timeout(timeout, onTimeout: () => null),
        _storage.read(key: _onboardingCompletedKey).timeout(timeout, onTimeout: () => null),
      ]);

      _rememberedEmail = results[0];
      _isBiometricEnabled = results[1] == 'true';
      _isOnboardingCompleted = results[2] == 'true';
    } catch (e) {
      // If anything fails, use default values
      _rememberedEmail = null;
      _isBiometricEnabled = false;
      _isOnboardingCompleted = false;
    }
  }
}
