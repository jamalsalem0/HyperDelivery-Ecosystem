import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../network/api_client.dart';
import '../../data/datasources/local/auth_local_datasource.dart';
import '../../data/datasources/remote/auth_remote_datasource.dart';
import '../../data/datasources/remote/ride_remote_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/ride_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/ride_repository.dart';
import '../../domain/usecases/auth/login_usecase.dart';
import '../../domain/usecases/auth/logout_usecase.dart';
import '../../domain/usecases/auth/register_usecase.dart';
import '../../domain/usecases/ride/request_ride_usecase.dart';
import '../../domain/usecases/ride/accept_ride_usecase.dart';
import '../../domain/usecases/ride/calculate_fare_usecase.dart';

@module
abstract class InjectionModule {
  // Network
  @lazySingleton
  ApiClient get apiClient => ApiClient();

  // Data Sources
  @lazySingleton
  AuthRemoteDataSource authRemoteDataSource(ApiClient apiClient) =>
      AuthRemoteDataSourceImpl(apiClient);

  @lazySingleton
  AuthLocalDataSource authLocalDataSource(SharedPreferences prefs) =>
      AuthLocalDataSourceImpl(prefs);

  @lazySingleton
  RideRemoteDataSource rideRemoteDataSource(ApiClient apiClient) =>
      RideRemoteDataSourceImpl(apiClient);

  // Repositories
  @lazySingleton
  AuthRepository authRepository(
    AuthRemoteDataSource remoteDataSource,
    AuthLocalDataSource localDataSource,
  ) =>
      AuthRepositoryImpl(
        remoteDataSource: remoteDataSource,
        localDataSource: localDataSource,
      );

  @lazySingleton
  RideRepository rideRepository(RideRemoteDataSource remoteDataSource) =>
      RideRepositoryImpl(remoteDataSource: remoteDataSource);

  // Use Cases - Auth
  @lazySingleton
  LoginUseCase loginUseCase(AuthRepository repository) =>
      LoginUseCase(repository);

  @lazySingleton
  RegisterUseCase registerUseCase(AuthRepository repository) =>
      RegisterUseCase(repository);

  @lazySingleton
  LogoutUseCase logoutUseCase(AuthRepository repository) =>
      LogoutUseCase(repository);

  // Use Cases - Ride
  @lazySingleton
  RequestRideUseCase requestRideUseCase(RideRepository repository) =>
      RequestRideUseCase(repository);

  @lazySingleton
  AcceptRideUseCase acceptRideUseCase(RideRepository repository) =>
      AcceptRideUseCase(repository);

  @lazySingleton
  CalculateFareUseCase calculateFareUseCase(RideRepository repository) =>
      CalculateFareUseCase(repository);
}