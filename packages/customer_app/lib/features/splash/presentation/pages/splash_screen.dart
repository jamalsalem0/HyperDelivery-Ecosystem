import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:core/core.dart';
import 'package:lottie/lottie.dart';
import '../../../../config/routes/app_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(seconds: 3));
    
    if (!mounted) return;
    
    final authState = context.read<AuthBloc>().state;
    
    if (authState is Authenticated) {
      context.go(AppRouter.home);
    } else {
      context.go(AppRouter.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppBorderRadius.xxl),
              ),
              child: Center(
                child: Icon(
                  Icons.local_taxi,
                  size: 100,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // App Name
            Text(
              AppConstants.appName,
              style: AppTextStyles.h1.copyWith(
                color: AppColors.white,
              ),
            ),
            
            const SizedBox(height: AppSpacing.md),
            
            // Tagline
            Text(
              'Your ride, your way',
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.white.withOpacity(0.8),
              ),
            ),
            
            const SizedBox(height: AppSpacing.xxl),
            
            // Loading Animation
            SizedBox(
              width: 100,
              height: 100,
              child: Lottie.asset(
                AssetConstants.loading,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}