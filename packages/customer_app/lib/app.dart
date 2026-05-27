import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:core/core.dart';
import 'config/routes/app_router.dart';

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Theme Cubit
        BlocProvider(
          create: (context) => ThemeCubit(getIt<SharedPreferences>()),
        ),
        
        // Auth Bloc
        BlocProvider(
          create: (context) => AuthBloc(
            loginUseCase: getIt<LoginUseCase>(),
            registerUseCase: getIt<RegisterUseCase>(),
            logoutUseCase: getIt<LogoutUseCase>(),
          )..add(const CheckAuthStatus()),
        ),
        
        // Ride Bloc
        BlocProvider(
          create: (context) => RideBloc(
            requestRideUseCase: getIt<RequestRideUseCase>(),
            acceptRideUseCase: getIt<AcceptRideUseCase>(),
            calculateFareUseCase: getIt<CalculateFareUseCase>(),
          ),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, themeState) {
          return MaterialApp.router(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            
            // Theme
            theme: LightTheme.theme,
            darkTheme: DarkTheme.theme,
            themeMode: themeState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            
            // Routing
            routerConfig: AppRouter.router,
            
            // Localization
            supportedLocales: const [
              Locale('en', 'US'),
              Locale('ar', 'EG'),
            ],
            locale: const Locale('en', 'US'),
            
            // Builder للتعامل مع Errors
            builder: (context, child) {
              // يمكن إضافة Error handling هنا
              return child ?? const SizedBox.shrink();
            },
          );
        },
      ),
    );
  }
}