import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Service for caching configuration data with TTL support.
class ConfigCacheService {
  ConfigCacheService(this._prefs);

  final SharedPreferences _prefs;

  // Cache TTL constants
  static const Duration defaultTTL = Duration(hours: 24);
  static const Duration appConfigTTL = Duration(hours: 1);

  // Cache key prefixes
  static const String _prefix = 'config_cache_';
  static const String _timestampSuffix = '_timestamp';

  /// Get cached data if valid.
  String? get(String key, {Duration ttl = defaultTTL}) {
    final String cacheKey = '$_prefix$key';
    final String timestampKey = '$_prefix$key$_timestampSuffix';

    final String? data = _prefs.getString(cacheKey);
    final int? timestamp = _prefs.getInt(timestampKey);

    if (data == null || timestamp == null) {
      return null;
    }

    final DateTime cachedAt = DateTime.fromMillisecondsSinceEpoch(timestamp);
    final DateTime now = DateTime.now();

    if (now.difference(cachedAt) > ttl) {
      // Cache expired, remove it
      _prefs.remove(cacheKey);
      _prefs.remove(timestampKey);
      return null;
    }

    return data;
  }

  /// Set cached data.
  Future<void> set(String key, String data) async {
    final String cacheKey = '$_prefix$key';
    final String timestampKey = '$_prefix$key$_timestampSuffix';

    await _prefs.setString(cacheKey, data);
    await _prefs.setInt(timestampKey, DateTime.now().millisecondsSinceEpoch);
  }

  /// Get cached list data if valid.
  List<Map<String, dynamic>>? getList(String key, {Duration ttl = defaultTTL}) {
    final String? data = get(key, ttl: ttl);
    if (data == null) {
      return null;
    }

    try {
      final dynamic decoded = jsonDecode(data);
      if (decoded is List) {
        return decoded.cast<Map<String, dynamic>>();
      }
    } catch (_) {
      // Invalid JSON, return null
    }
    return null;
  }

  /// Set cached list data.
  Future<void> setList(String key, List<Map<String, dynamic>> data) async {
    await set(key, jsonEncode(data));
  }

  /// Get cached map data if valid.
  Map<String, dynamic>? getMap(String key, {Duration ttl = defaultTTL}) {
    final String? data = get(key, ttl: ttl);
    if (data == null) {
      return null;
    }

    try {
      final dynamic decoded = jsonDecode(data);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
    } catch (_) {
      // Invalid JSON, return null
    }
    return null;
  }

  /// Set cached map data.
  Future<void> setMap(String key, Map<String, dynamic> data) async {
    await set(key, jsonEncode(data));
  }

  /// Clear specific cache key.
  Future<void> clear(String key) async {
    final String cacheKey = '$_prefix$key';
    final String timestampKey = '$_prefix$key$_timestampSuffix';
    await _prefs.remove(cacheKey);
    await _prefs.remove(timestampKey);
  }

  /// Clear all configuration caches.
  Future<void> clearAll() async {
    final Set<String> keys = _prefs.getKeys();
    for (final String key in keys) {
      if (key.startsWith(_prefix)) {
        await _prefs.remove(key);
      }
    }
  }
}

/// Cache keys for configuration data.
class ConfigCacheKeys {
  ConfigCacheKeys._();

  static const String banks = 'banks';
  static const String countries = 'countries';
  static String states(String countryCode) => 'states_$countryCode';
  static const String currencies = 'currencies';
  static const String kycDocumentTypes = 'kyc_document_types';
  static const String relationships = 'relationships';
  static const String paymentMethods = 'payment_methods';
  static const String notificationChannels = 'notification_channels';
  static const String notificationCategories = 'notification_categories';
  static const String ticketCategories = 'ticket_categories';
  static const String legalDocumentTypes = 'legal_document_types';
  static const String appConfig = 'app_config';
}
