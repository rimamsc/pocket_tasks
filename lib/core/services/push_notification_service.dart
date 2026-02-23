import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// Background message handler - must be a top-level function.
/// Called when app is in background or terminated.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  debugPrint('[PushNotification] Background message: ${message.messageId}');
}

/// Callback for when a push token should be registered with the backend.
typedef OnPushTokenRegister =
    Future<void> Function({
      required String pushToken,
      required String deviceId,
      String? platform,
      String? deviceName,
      String? osVersion,
      String? appVersion,
    });

/// Callback for when a push token should be unregistered from the backend.
typedef OnPushTokenUnregister = Future<void> Function({required String deviceId});

/// Service for handling Firebase Cloud Messaging push notifications.
///
/// This service:
/// - Gets the FCM token from Firebase Messaging
/// - Handles token refresh
/// - Displays local notifications for foreground messages
/// - Handles notification tap navigation
/// - Registers/unregisters tokens with your backend
class PushNotificationService {
  PushNotificationService();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();
  final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();

  StreamSubscription<RemoteMessage>? _onMessageSubscription;
  StreamSubscription<RemoteMessage>? _onMessageOpenedAppSubscription;
  StreamSubscription<String>? _onTokenRefreshSubscription;

  String? _deviceId;
  String? _currentPushToken;
  OnPushTokenRegister? _onTokenRegister;
  OnPushTokenUnregister? _onTokenUnregister;

  /// Whether the service has been initialized.
  bool _isInitialized = false;

  /// Whether the user is currently authenticated.
  /// Used to prevent registration attempts before login.
  bool _isUserAuthenticated = false;

  /// Gets the current device ID.
  String? get deviceId => _deviceId;

  /// Gets the current FCM push token.
  String? get currentPushToken => _currentPushToken;

  /// Whether the service is initialized.
  bool get isInitialized => _isInitialized;

  /// Android notification channel for high importance notifications.
  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'fam_investment_channel',
    'FAM Investment Notifications',
    description: 'Notifications from FAM Investment App',
    importance: Importance.high,
  );

  /// Initializes the push notification service.
  ///
  /// Call this after Firebase.initializeApp() in main.dart.
  Future<void> initialize({OnPushTokenRegister? onTokenRegister, OnPushTokenUnregister? onTokenUnregister}) async {
    if (_isInitialized) {
      debugPrint('[PushNotification] Already initialized');
      return;
    }

    _onTokenRegister = onTokenRegister;
    _onTokenUnregister = onTokenUnregister;

    // Get device ID
    _deviceId = await _getDeviceId();

    // Initialize local notifications for foreground display
    await _initializeLocalNotifications();

    // Set up Firebase message handlers
    _setupMessageHandlers();

    // Set up token refresh listener
    _setupTokenRefreshListener();

    _isInitialized = true;
    debugPrint('[PushNotification] Service initialized with deviceId: $_deviceId');
  }

  /// Requests notification permissions and gets the FCM token.
  ///
  /// Returns true if permission was granted.
  Future<bool> requestPermission() async {
    final NotificationSettings settings = await _messaging.requestPermission();

    final bool isAuthorized =
        settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional;

    debugPrint('[PushNotification] Permission status: ${settings.authorizationStatus}');

    if (isAuthorized) {
      // Get and register the FCM token
      await _getAndRegisterToken();
    }

    return isAuthorized;
  }

  /// Gets the current permission status.
  Future<AuthorizationStatus> getPermissionStatus() async {
    final NotificationSettings settings = await _messaging.getNotificationSettings();
    return settings.authorizationStatus;
  }

  /// Checks if notifications are authorized.
  Future<bool> areNotificationsEnabled() async {
    final AuthorizationStatus status = await getPermissionStatus();
    return status == AuthorizationStatus.authorized || status == AuthorizationStatus.provisional;
  }

  /// Gets the FCM token and registers it with the backend.
  Future<String?> _getAndRegisterToken() async {
    try {
      final String? token = await _messaging.getToken();

      if (token != null && token != _currentPushToken) {
        _currentPushToken = token;
        debugPrint('[PushNotification] FCM Token obtained: ${token.substring(0, 20)}...');

        // Register token with backend
        await _registerTokenWithBackend();
      }

      return token;
    } catch (e) {
      debugPrint('[PushNotification] Error getting FCM token: $e');
      return null;
    }
  }

  /// Registers the current push token with the backend.
  Future<void> _registerTokenWithBackend() async {
    if (_currentPushToken == null || _deviceId == null) {
      debugPrint('[PushNotification] Cannot register: missing token or deviceId');
      return;
    }

    if (_onTokenRegister == null) {
      debugPrint('[PushNotification] No registration callback configured');
      return;
    }

    try {
      final Map<String, String> deviceInfo = await _getDeviceInfo();
      final PackageInfo packageInfo = await PackageInfo.fromPlatform();

      await _onTokenRegister!(
        pushToken: _currentPushToken!,
        deviceId: _deviceId!,
        platform: deviceInfo['platform'],
        deviceName: deviceInfo['deviceName'],
        osVersion: deviceInfo['osVersion'],
        appVersion: packageInfo.version,
      );

      debugPrint('[PushNotification] Token registered with backend');
    } catch (e) {
      debugPrint('[PushNotification] Failed to register token: $e');
    }
  }

  /// Registers the push token when user logs in.
  ///
  /// Call this after successful authentication.
  Future<void> registerTokenOnLogin() async {
    _isUserAuthenticated = true;
    debugPrint('[PushNotification] User authenticated, registering token');

    final bool authorized = await areNotificationsEnabled();
    if (!authorized) {
      debugPrint('[PushNotification] Not authorized, requesting permission');
      await requestPermission();
      return;
    }

    await _getAndRegisterToken();
  }

  /// Unregisters the push token when user logs out.
  ///
  /// Call this before clearing user session.
  Future<void> unregisterToken() async {
    // Only unregister if user was authenticated
    if (!_isUserAuthenticated) {
      debugPrint('[PushNotification] User not authenticated, skipping unregister');
      return;
    }

    _isUserAuthenticated = false;

    if (_deviceId == null) {
      debugPrint('[PushNotification] Cannot unregister: no deviceId');
      return;
    }

    if (_onTokenUnregister == null) {
      debugPrint('[PushNotification] No unregistration callback configured');
      return;
    }

    try {
      await _onTokenUnregister!(deviceId: _deviceId!);
      _currentPushToken = null;
      debugPrint('[PushNotification] Token unregistered from backend');
    } catch (e) {
      debugPrint('[PushNotification] Failed to unregister token: $e');
    }
  }

  /// Deletes the FCM token completely (use for complete sign out).
  Future<void> deleteToken() async {
    try {
      await _messaging.deleteToken();
      _currentPushToken = null;
      debugPrint('[PushNotification] FCM token deleted');
    } catch (e) {
      debugPrint('[PushNotification] Error deleting FCM token: $e');
    }
  }

  /// Gets the unique device identifier.
  Future<String> _getDeviceId() async {
    if (Platform.isAndroid) {
      final AndroidDeviceInfo info = await _deviceInfo.androidInfo;
      return info.id;
    } else if (Platform.isIOS) {
      final IosDeviceInfo info = await _deviceInfo.iosInfo;
      return info.identifierForVendor ?? 'unknown';
    }
    return 'unknown';
  }

  /// Gets device information for registration.
  Future<Map<String, String>> _getDeviceInfo() async {
    if (Platform.isAndroid) {
      final AndroidDeviceInfo info = await _deviceInfo.androidInfo;
      return <String, String>{
        'platform': 'android',
        'deviceName': '${info.manufacturer} ${info.model}',
        'osVersion': 'Android ${info.version.release}',
      };
    } else if (Platform.isIOS) {
      final IosDeviceInfo info = await _deviceInfo.iosInfo;
      return <String, String>{
        'platform': 'ios',
        'deviceName': info.name,
        'osVersion': '${info.systemName} ${info.systemVersion}',
      };
    }
    return <String, String>{'platform': 'unknown', 'deviceName': 'Unknown Device', 'osVersion': 'Unknown'};
  }

  /// Initializes local notifications for foreground display.
  Future<void> _initializeLocalNotifications() async {
    // Android initialization
    const AndroidInitializationSettings androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');

    // iOS initialization
    const DarwinInitializationSettings iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const InitializationSettings initSettings = InitializationSettings(android: androidSettings, iOS: iosSettings);

    await _localNotifications.initialize(initSettings, onDidReceiveNotificationResponse: _handleLocalNotificationTap);

    // Create Android notification channel
    if (Platform.isAndroid) {
      await _localNotifications
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(_channel);
    }
  }

  /// Sets up Firebase message handlers.
  void _setupMessageHandlers() {
    // Foreground messages
    _onMessageSubscription = FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

    // When app is opened from a notification (background state)
    _onMessageOpenedAppSubscription = FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationOpen);

    // Check if app was opened from a notification (terminated state)
    _checkInitialMessage();
  }

  /// Sets up listener for token refresh events.
  void _setupTokenRefreshListener() {
    _onTokenRefreshSubscription = _messaging.onTokenRefresh.listen((String token) async {
      debugPrint('[PushNotification] Token refreshed');
      _currentPushToken = token;
      // Only register if user is authenticated
      if (_isUserAuthenticated) {
        await _registerTokenWithBackend();
      }
    });
  }

  /// Checks if app was launched from a notification.
  Future<void> _checkInitialMessage() async {
    final RemoteMessage? initialMessage = await _messaging.getInitialMessage();

    if (initialMessage != null) {
      debugPrint('[PushNotification] App opened from terminated state via notification');
      // Delay navigation to ensure app is fully initialized
      Future<void>.delayed(const Duration(milliseconds: 500), () {
        _handleNotificationOpen(initialMessage);
      });
    }
  }

  /// Handles messages received while app is in foreground.
  Future<void> _handleForegroundMessage(RemoteMessage message) async {
    debugPrint('[PushNotification] Foreground message: ${message.notification?.title}');

    final RemoteNotification? notification = message.notification;
    final AndroidNotification? android = message.notification?.android;

    // Show local notification for foreground messages
    if (notification != null) {
      await _localNotifications.show(
        notification.hashCode,
        notification.title,
        notification.body,
        NotificationDetails(
          android: AndroidNotificationDetails(
            _channel.id,
            _channel.name,
            channelDescription: _channel.description,
            icon: android?.smallIcon ?? '@mipmap/ic_launcher',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: const DarwinNotificationDetails(presentAlert: true, presentBadge: true, presentSound: true),
        ),
        payload: jsonEncode(message.data),
      );
    }
  }

  /// Handles when user taps on a Firebase notification to open the app.
  void _handleNotificationOpen(RemoteMessage message) {
    debugPrint('[PushNotification] Notification opened: ${message.data}');
    _navigateFromNotification(message.data);
  }

  /// Handles local notification tap.
  void _handleLocalNotificationTap(NotificationResponse response) {
    debugPrint('[PushNotification] Local notification tapped');

    if (response.payload != null) {
      try {
        final Map<String, dynamic> data = jsonDecode(response.payload!) as Map<String, dynamic>;
        _navigateFromNotification(data);
      } catch (e) {
        debugPrint('[PushNotification] Error parsing notification payload: $e');
      }
    }
  }

  /// Navigates to appropriate screen based on notification data.
  void _navigateFromNotification(Map<String, dynamic> data) {
    final String? type = data['type'] as String?;
    final String? id = data['id'] as String?;

    debugPrint('[PushNotification] Navigating - type: $type, id: $id');

   
  }

  /// Subscribes to a topic for targeted notifications.
  Future<void> subscribeToTopic(String topic) async {
    try {
      await _messaging.subscribeToTopic(topic);
      debugPrint('[PushNotification] Subscribed to topic: $topic');
    } catch (e) {
      debugPrint('[PushNotification] Error subscribing to topic: $e');
    }
  }

  /// Unsubscribes from a topic.
  Future<void> unsubscribeFromTopic(String topic) async {
    try {
      await _messaging.unsubscribeFromTopic(topic);
      debugPrint('[PushNotification] Unsubscribed from topic: $topic');
    } catch (e) {
      debugPrint('[PushNotification] Error unsubscribing from topic: $e');
    }
  }

  /// Disposes the service and cleans up resources.
  void dispose() {
    _onMessageSubscription?.cancel();
    _onMessageOpenedAppSubscription?.cancel();
    _onTokenRefreshSubscription?.cancel();
    _isInitialized = false;
    debugPrint('[PushNotification] Service disposed');
  }
}
