/// Reasons for sign out request.
enum RequestSignOutReason {
  /// User's token has expired or is invalid.
  invalidToken,

  /// User's account has been banned.
  banned,

  /// User manually requested sign out.
  userRequested,

  /// Session has expired due to inactivity.
  sessionExpired,
}

/// Publisher interface for sign out requests.
abstract class RequestSignOutPublisher {
  /// Notifies subscribers about a sign out request.
  void notify(RequestSignOutReason reason);
}

/// Subscriber interface for sign out requests.
abstract class RequestSignOutSubscriber {
  /// Subscribes to sign out requests.
  void subscribe(void Function(RequestSignOutReason reason) callback);

  /// Unsubscribes from sign out requests.
  void unsubscribe();
}

/// Combined publisher and subscriber implementation.
class RequestSignOutNotifier
    implements RequestSignOutPublisher, RequestSignOutSubscriber {
  void Function(RequestSignOutReason reason)? _callback;

  @override
  void notify(RequestSignOutReason reason) {
    _callback?.call(reason);
  }

  @override
  void subscribe(void Function(RequestSignOutReason reason) callback) {
    _callback = callback;
  }

  @override
  void unsubscribe() {
    _callback = null;
  }
}
