import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/ride.dart';
import '../entities/location.dart';

abstract class RideRepository {
  // Customer methods
  Future<Either<Failure, Ride>> requestRide({
    required String customerId,
    required Location pickupLocation,
    required Location dropoffLocation,
    required VehicleType vehicleType,
    required PaymentMethod paymentMethod,
  });

  Future<Either<Failure, void>> cancelRide({
    required String rideId,
    required String reason,
  });

  Future<Either<Failure, double>> calculateFare({
    required Location pickupLocation,
    required Location dropoffLocation,
    required VehicleType vehicleType,
  });

  // Driver methods
  Future<Either<Failure, List<Ride>>> getNearbyRides({
    required String driverId,
    required Location currentLocation,
    required double radiusKm,
  });

  Future<Either<Failure, Ride>> acceptRide({
    required String rideId,
    required String driverId,
  });

  Future<Either<Failure, Ride>> startRide({
    required String rideId,
  });

  Future<Either<Failure, Ride>> completeRide({
    required String rideId,
    required double actualFare,
    required int actualDuration,
  });

  // Common methods
  Future<Either<Failure, Ride>> getRideById({
    required String rideId,
  });

  Future<Either<Failure, List<Ride>>> getRideHistory({
    required String userId,
    int? limit,
  });

  Future<Either<Failure, void>> rateRide({
    required String rideId,
    required double rating,
    String? feedback,
    required bool isCustomer,
  });

  Stream<Ride> trackRide({required String rideId});
}