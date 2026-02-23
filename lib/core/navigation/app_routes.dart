/// Route definition class
class AppRoute {
  const AppRoute({required this.path, required this.name});
  final String path;
  final String name;
}

/// All application routes
class AppRoutes {
  AppRoutes._();

  // Onboarding & Welcome
  static const AppRoute splash = AppRoute(path: '/splash', name: 'splash');
  static const AppRoute onboarding = AppRoute(path: '/onboarding', name: 'onboarding');
  static const AppRoute welcome = AppRoute(path: '/welcome', name: 'welcome');

  // Authentication
  static const AppRoute login = AppRoute(path: '/login', name: 'login');
  static const AppRoute register = AppRoute(path: '/register', name: 'register');
  static const AppRoute verifyBvn = AppRoute(path: '/verify-bvn', name: 'verify-bvn');
  static const AppRoute registerExistingCustomer = AppRoute(
    path: '/register-existing-customer',
    name: 'register-existing-customer',
  );
  static const AppRoute verifyEmail = AppRoute(path: '/verify-email', name: 'verify-email');
  static const AppRoute enterPhone = AppRoute(path: '/enter-phone', name: 'enter-phone');
  static const AppRoute verifyPhone = AppRoute(path: '/verify-phone', name: 'verify-phone');
  static const AppRoute forgotPassword = AppRoute(path: '/forgot-password', name: 'forgot-password');
  static const AppRoute verifyResetCode = AppRoute(path: '/verify-reset-code', name: 'verify-reset-code');
  static const AppRoute resetPassword = AppRoute(path: '/reset-password', name: 'reset-password');
  static const AppRoute setPassword = AppRoute(path: '/set-password', name: 'set-password');
  static const AppRoute setupTransactionPin = AppRoute(
    path: '/setup-transaction-pin',
    name: 'setup-transaction-pin',
  );
  static const AppRoute transactionPinSettings = AppRoute(
    path: '/transaction-pin-settings',
    name: 'transaction-pin-settings',
  );
  static const AppRoute changeTransactionPin = AppRoute(
    path: '/change-transaction-pin',
    name: 'change-transaction-pin',
  );
  static const AppRoute resetTransactionPin = AppRoute(
    path: '/reset-transaction-pin',
    name: 'reset-transaction-pin',
  );

  // Main App - Dashboard
  static const AppRoute home = AppRoute(path: '/', name: 'home');
  static const AppRoute dashboard = AppRoute(path: '/dashboard', name: 'dashboard');
  static const AppRoute transactionHistory = AppRoute(path: '/transactions', name: 'transactions');
  static const AppRoute transactionDetails = AppRoute(path: '/transactions/:id', name: 'transaction-details');
  static const AppRoute paymentHistory = AppRoute(path: '/payments', name: 'payments');
  static const AppRoute paymentDetails = AppRoute(path: '/payments/details', name: 'payment-details');

  // Products & Investment
  static const AppRoute products = AppRoute(path: '/products', name: 'products');
  static const AppRoute productDetails = AppRoute(path: '/products/:id', name: 'product-details');
  static const AppRoute invest = AppRoute(path: '/invest/:productId', name: 'invest');
  static const AppRoute paymentMethod = AppRoute(path: '/payment-method', name: 'payment-method');
  static const AppRoute investmentSuccess = AppRoute(path: '/investment-success', name: 'investment-success');

  // Portfolio
  static const AppRoute portfolio = AppRoute(path: '/portfolio', name: 'portfolio');
  static const AppRoute holdingDetails = AppRoute(path: '/portfolio/:id', name: 'holding-details');

  // Portfolio
  static const AppRoute portfolioAnomalies = AppRoute(path: '/portfolio-anomalies', name: 'portfolio-anomalies');

  // Redemption
  static const AppRoute redeem = AppRoute(path: '/redeem', name: 'redeem');
  static const AppRoute redemptionHistory = AppRoute(path: '/redemption-history', name: 'redemption-history');
  static const AppRoute redeemDetails = AppRoute(path: '/redeem/:id', name: 'redeem-details');
  static const AppRoute confirmRedemption = AppRoute(path: '/confirm-redemption', name: 'confirm-redemption');
  static const AppRoute redemptionSuccess = AppRoute(path: '/redemption-success', name: 'redemption-success');

  // Profile & Settings
  static const AppRoute profile = AppRoute(path: '/profile', name: 'profile');
  static const AppRoute editProfile = AppRoute(path: '/edit-profile', name: 'edit-profile');
  static const AppRoute viewUserDetails = AppRoute(path: '/view-user-details', name: 'view-user-details');
  static const AppRoute settings = AppRoute(path: '/settings', name: 'settings');
  static const AppRoute notificationSettings = AppRoute(path: '/notification-settings', name: 'notification-settings');
  static const AppRoute notificationPreferences = AppRoute(path: '/notification-preferences', name: 'notification-preferences');
  static const AppRoute securitySettings = AppRoute(path: '/security-settings', name: 'security-settings');
  static const AppRoute twoFactorAuth = AppRoute(path: '/two-factor-auth', name: 'two-factor-auth');
  static const AppRoute changePassword = AppRoute(path: '/change-password', name: 'change-password');
  static const AppRoute deviceManagement = AppRoute(path: '/device-management', name: 'device-management');
  static const AppRoute activityLog = AppRoute(path: '/activity-log', name: 'activity-log');
  static const AppRoute verificationStatus = AppRoute(path: '/verification-status', name: 'verification-status');
  static const AppRoute accountStatement = AppRoute(path: '/account-statement', name: 'account-statement');
  static const AppRoute newDeviceDetected = AppRoute(path: '/new-device', name: 'new-device');

  // Support
  static const AppRoute faqs = AppRoute(path: '/faqs', name: 'faqs');
  static const AppRoute supportTickets = AppRoute(path: '/support-tickets', name: 'support-tickets');
  static const AppRoute createTicket = AppRoute(path: '/create-ticket', name: 'create-ticket');
  static const AppRoute ticketDetails = AppRoute(path: '/support-tickets/:id', name: 'ticket-details');

  // Legal (Terms & Privacy)
  static const AppRoute termsPrivacy = AppRoute(path: '/terms-privacy', name: 'terms-privacy');
  static const AppRoute termsOfService = AppRoute(path: '/terms-of-service', name: 'terms-of-service');
  static const AppRoute privacyPolicy = AppRoute(path: '/privacy-policy', name: 'privacy-policy');

  // Notifications
  static const AppRoute notifications = AppRoute(path: '/notifications', name: 'notifications');

  // Account Verification
  static const AppRoute accountVerification = AppRoute(
    path: '/account-verification',
    name: 'account-verification',
  );
  static const AppRoute identityVerification = AppRoute(
    path: '/identity-verification',
    name: 'identity-verification',
  );
  static const AppRoute proofOfAddress = AppRoute(
    path: '/proof-of-address',
    name: 'proof-of-address',
  );
  static const AppRoute nextOfKin = AppRoute(
    path: '/next-of-kin',
    name: 'next-of-kin',
  );
  static const AppRoute bankAccountDetails = AppRoute(
    path: '/bank-account-details',
    name: 'bank-account-details',
  );
  static const AppRoute verificationComplete = AppRoute(
    path: '/verification-complete',
    name: 'verification-complete',
  );
}
