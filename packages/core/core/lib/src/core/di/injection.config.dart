// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../data/datasources/local/auth_local_datasource.dart' as _i17;
import '../../data/datasources/remote/auth_remote_datasource.dart' as _i1057;
import '../../data/datasources/remote/ride_remote_datasource.dart' as _i350;
import '../../domain/repositories/auth_repository.dart' as _i1073;
import '../../domain/repositories/ride_repository.dart' as _i509;
import '../../domain/usecases/auth/login_usecase.dart' as _i461;
import '../../domain/usecases/auth/logout_usecase.dart' as _i320;
import '../../domain/usecases/auth/register_usecase.dart' as _i659;
import '../../domain/usecases/ride/accept_ride_usecase.dart' as _i270;
import '../../domain/usecases/ride/calculate_fare_usecase.dart' as _i970;
import '../../domain/usecases/ride/request_ride_usecase.dart' as _i766;
import '../network/api_client.dart' as _i557;
import 'injection_module.dart' as _i212;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final injectionModule = _$InjectionModule();
    gh.lazySingleton<_i557.ApiClient>(() => injectionModule.apiClient);
    gh.lazySingleton<_i17.AuthLocalDataSource>(() =>
        injectionModule.authLocalDataSource(gh<_i460.SharedPreferences>()));
    gh.lazySingleton<_i1057.AuthRemoteDataSource>(
        () => injectionModule.authRemoteDataSource(gh<_i557.ApiClient>()));
    gh.lazySingleton<_i350.RideRemoteDataSource>(
        () => injectionModule.rideRemoteDataSource(gh<_i557.ApiClient>()));
    gh.lazySingleton<_i1073.AuthRepository>(
        () => injectionModule.authRepository(
              gh<_i1057.AuthRemoteDataSource>(),
              gh<_i17.AuthLocalDataSource>(),
            ));
    gh.lazySingleton<_i461.LoginUseCase>(
        () => injectionModule.loginUseCase(gh<_i1073.AuthRepository>()));
    gh.lazySingleton<_i659.RegisterUseCase>(
        () => injectionModule.registerUseCase(gh<_i1073.AuthRepository>()));
    gh.lazySingleton<_i320.LogoutUseCase>(
        () => injectionModule.logoutUseCase(gh<_i1073.AuthRepository>()));
    gh.lazySingleton<_i509.RideRepository>(
        () => injectionModule.rideRepository(gh<_i350.RideRemoteDataSource>()));
    gh.lazySingleton<_i766.RequestRideUseCase>(
        () => injectionModule.requestRideUseCase(gh<_i509.RideRepository>()));
    gh.lazySingleton<_i270.AcceptRideUseCase>(
        () => injectionModule.acceptRideUseCase(gh<_i509.RideRepository>()));
    gh.lazySingleton<_i970.CalculateFareUseCase>(
        () => injectionModule.calculateFareUseCase(gh<_i509.RideRepository>()));
    return this;
  }
}

class _$InjectionModule extends _i212.InjectionModule {}
