class AppConstants {
  // App Info
  static const String appName = 'Mother Teressa';
  static const String appTagline = 'Healthcare Made Simple';

  // API Endpoints (Replace with actual URLs)
  static const String baseUrl = 'https://api.motherteressa.com';
  static const String apiVersion = '/v1';

  // Storage Keys
  static const String keyIsLoggedIn = 'is_logged_in';
  static const String keyUserToken = 'user_token';
  static const String keyUserId = 'user_id';
  static const String keyUserPhone = 'user_phone';
  static const String keyUserEmail = 'user_email';
  static const String keyUserName = 'user_name';
  static const String keyHasMembership = 'has_membership';
  static const String keyMembershipId = 'membership_id';
  static const String keyReferralCode = 'referral_code';

  // Animation Durations
  static const Duration splashDuration = Duration(seconds: 3);
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);

  // Membership
  static const double referralCommission = 0.5; // 50%

  // Pagination
  static const int pageSize = 20;
  static const int videosPerPage = 10;

  // Distance Filters (in km)
  static const List<int> distanceFilters = [5, 10, 25, 50, 100];

  // Video Settings
  static const int maxVideoSize = 100; // MB
  static const int videoThumbnailQuality = 75;

  // Wallet
  static const String currencySymbol = '₹';
  static const double minWalletBalance = 0;

  // Razorpay (Replace with actual keys)
  static const String razorpayKeyId = 'rzp_test_xxxxxxxxxxxxx';

  // Firebase (Configure in firebase options)
  static const String fcmServerKey = 'your_fcm_server_key';

  // Regex Patterns
  static const String phonePattern = r'^[6-9]\d{9}$';
  static const String emailPattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';

  // Error Messages
  static const String networkError = 'Please check your internet connection';
  static const String serverError = 'Something went wrong. Please try again';
  static const String sessionExpired = 'Session expired. Please login again';
}
