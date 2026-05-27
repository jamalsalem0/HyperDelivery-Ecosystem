import 'package:customer_app/features/profile/presentation/pages/settings_screen.dart';
import 'package:customer_app/features/splash/presentation/pages/login_screen.dart';
import 'package:customer_app/features/splash/presentation/pages/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/splash/presentation/pages/splash_screen.dart';
import '../../features/home/presentation/pages/home_screen.dart';
import '../../features/ride/presentation/pages/request_ride_screen.dart';
import '../../features/ride/presentation/pages/finding_driver_screen.dart';
import '../../features/ride/presentation/pages/trip_tracking_screen.dart';
import '../../features/ride/presentation/pages/rate_ride_screen.dart';
import '../../features/history/presentation/pages/trip_history_screen.dart';
import '../../features/profile/presentation/pages/profile_screen.dart';

class AppRouter {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String requestRide = '/request-ride';
  static const String findingDriver = '/finding-driver';
  static const String tripTracking = '/trip-tracking';
  static const String rateRide = '/rate-ride';
  static const String history = '/history';
  static const String profile = '/profile';
  static const String settings = '/settings';

  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      // Splash
      GoRoute(
        path: splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      
      // Auth Routes
      GoRoute(
        path: login,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: register,
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
      
      // Main Routes
      GoRoute(
        path: home,
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      
      // Ride Routes
      GoRoute(
        path: requestRide,
        name: 'requestRide',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return RequestRideScreen(
            pickupLocation: extra?['pickupLocation'],
            dropoffLocation: extra?['dropoffLocation'],
          );
        },
      ),
      GoRoute(
        path: findingDriver,
        name: 'findingDriver',
        builder: (context, state) {
          final rideId = state.extra as String;
          return FindingDriverScreen(rideId: rideId);
        },
      ),
      GoRoute(
        path: tripTracking,
        name: 'tripTracking',
        builder: (context, state) {
          final rideId = state.extra as String;
          return TripTrackingScreen(rideId: rideId);
        },
      ),
      GoRoute(
        path: rateRide,
        name: 'rateRide',
        builder: (context, state) {
          final rideId = state.extra as String;
          return RateRideScreen(rideId: rideId);
        },
      ),
      
      // Other Routes
      GoRoute(
        path: history,
        name: 'history',
        builder: (context, state) => const TripHistoryScreen(),
      ),
      GoRoute(
        path: profile,
        name: 'profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: settings,
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
    
    // Error handling
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Page not found: ${state.uri}'),
      ),
    ),
  );
}