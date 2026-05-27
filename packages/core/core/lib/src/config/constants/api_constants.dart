class ApiConstants {
  // Base URLs
  static const String baseUrl = 'https://your-api-domain.com/api/v1';
  static const String socketUrl = 'wss://your-api-domain.com';
  
  // Auth Endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String resetPassword = '/auth/reset-password';
  static const String currentUser = '/auth/me';
  
  // Ride Endpoints
  static const String requestRide = '/rides/request';
  static const String cancelRide = '/rides/{id}/cancel';
  static const String calculateFare = '/rides/calculate-fare';
  static const String nearbyRides = '/rides/nearby';
  static const String acceptRide = '/rides/{id}/accept';
  static const String startRide = '/rides/{id}/start';
  static const String completeRide = '/rides/{id}/complete';
  static const String rideHistory = '/rides/history';
  static const String rateRide = '/rides/{id}/rate';
  
  // User Endpoints
  static const String updateProfile = '/users/{id}';
  static const String uploadImage = '/users/upload-image';
  
  // Payment Endpoints
  static const String addPaymentMethod = '/payments/methods';
  static const String processPayment = '/payments/process';
  
  // Timeout
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}