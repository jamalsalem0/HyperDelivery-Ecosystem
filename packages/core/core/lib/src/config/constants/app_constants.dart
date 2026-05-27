class AppConstants {
  // App Info
  static const String appName = 'Ride Sharing';
  static const String appVersion = '1.0.0';
  
  // Map Settings
  static const double defaultZoom = 15.0;
  static const double searchRadiusKm = 5.0;
  
  // Fare Calculation (Example rates)
  static const double baseFare = 10.0;
  static const double perKmRate = 5.0;
  static const double perMinuteRate = 1.0;
  
  // Vehicle Type Multipliers
  static const Map<String, double> vehicleMultipliers = {
    'economy': 1.0,
    'comfort': 1.5,
    'premium': 2.0,
  };
  
  // Validation
  static const int minPasswordLength = 8;
  static const int maxNameLength = 50;
  static const int minPhoneLength = 10;
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Cache Duration
  static const Duration cacheExpiry = Duration(hours: 24);
  
  // Ride Settings
  static const Duration maxWaitTime = Duration(minutes: 10);
  static const double maxCancellationDistance = 1.0; // km
  
  // Rating
  static const double minRating = 1.0;
  static const double maxRating = 5.0;
  
  // Assets
  static const String logoPath = 'assets/images/logo.png';
  static const String loadingAnimation = 'assets/animations/loading.json';
  static const String emptyAnimation = 'assets/animations/empty.json';
  static const String successAnimation = 'assets/animations/success.json';
}