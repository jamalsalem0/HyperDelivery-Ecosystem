import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/user.dart';

abstract class UserRepository {
  Future<Either<Failure, User>> getUserById({
    required String userId,
  });

  Future<Either<Failure, User>> updateUser({
    required String userId,
    String? name,
    String? phoneNumber,
    String? profileImage,
  });

  Future<Either<Failure, void>> updateDriverStatus({
    required String driverId,
    required bool isOnline,
  });

  Future<Either<Failure, void>> updateDriverLocation({
    required String driverId,
    required double latitude,
    required double longitude,
  });

  Future<Either<Failure, List<User>>> searchDrivers({
    required double latitude,
    required double longitude,
    required double radiusKm,
  });
}