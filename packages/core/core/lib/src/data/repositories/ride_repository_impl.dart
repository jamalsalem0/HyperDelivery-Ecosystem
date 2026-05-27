import 'package:dartz/dartz.dart';
import '../../core/error/exceptions.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/location.dart';
import '../../domain/entities/ride.dart';
import '../../domain/repositories/ride_repository.dart';
import '../datasources/remote/ride_remote_datasource.dart';

class RideRepositoryImpl implements RideRepository {
  final RideRemoteDataSource remoteDataSource;

  RideRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, Ride>> requestRide({
    required String customerId,
    required Location pickupLocation,
    required Location dropoffLocation,
    required VehicleType vehicleType,
    required PaymentMethod paymentMethod,
  }) async {
    try {
      final rideModel = await remoteDataSource.requestRide(
        customerId: customerId,
        pickupLocation: pickupLocation,
        dropoffLocation: dropoffLocation,
        vehicleType: vehicleType,
        paymentMethod: paymentMethod,
      );
      
      return Right(rideModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> cancelRide({
    required String rideId,
    required String reason,
  }) async {
    try {
      await remoteDataSource.cancelRide(
        rideId: rideId,
        reason: reason,
      );
      
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, double>> calculateFare({
    required Location pickupLocation,
    required Location dropoffLocation,
    required VehicleType vehicleType,
  }) async {
    try {
      final fare = await remoteDataSource.calculateFare(
        pickupLocation: pickupLocation,
        dropoffLocation: dropoffLocation,
        vehicleType: vehicleType,
      );
      
      return Right(fare);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Ride>>> getNearbyRides({
    required String driverId,
    required Location currentLocation,
    required double radiusKm,
  }) async {
    try {
      final rideModels = await remoteDataSource.getNearbyRides(
        driverId: driverId,
        currentLocation: currentLocation,
        radiusKm: radiusKm,
      );
      
      final rides = rideModels.map((model) => model.toEntity()).toList();
      return Right(rides);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Ride>> acceptRide({
    required String rideId,
    required String driverId,
  }) async {
    try {
      final rideModel = await remoteDataSource.acceptRide(
        rideId: rideId,
        driverId: driverId,
      );
      
      return Right(rideModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Ride>> startRide({
    required String rideId,
  }) async {
    try {
      final rideModel = await remoteDataSource.startRide(rideId: rideId);
      return Right(rideModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Ride>> completeRide({
    required String rideId,
    required double actualFare,
    required int actualDuration,
  }) async {
    try {
      final rideModel = await remoteDataSource.completeRide(
        rideId: rideId,
        actualFare: actualFare,
        actualDuration: actualDuration,
      );
      
      return Right(rideModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Ride>> getRideById({
    required String rideId,
  }) async {
    try {
      final rideModel = await remoteDataSource.getRideById(rideId: rideId);
      return Right(rideModel.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Ride>>> getRideHistory({
    required String userId,
    int? limit,
  }) async {
    try {
      final rideModels = await remoteDataSource.getRideHistory(
        userId: userId,
        limit: limit,
      );
      
      final rides = rideModels.map((model) => model.toEntity()).toList();
      return Right(rides);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> rateRide({
    required String rideId,
    required double rating,
    String? feedback,
    required bool isCustomer,
  }) async {
    try {
      await remoteDataSource.rateRide(
        rideId: rideId,
        rating: rating,
        feedback: feedback,
        isCustomer: isCustomer,
      );
      
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<Ride> trackRide({required String rideId}) {
    // هنا هنستخدم Firebase Firestore للـ Real-time tracking
    // أو يمكن استخدام WebSockets
    throw UnimplementedError('Will be implemented with Firebase');
  }
}