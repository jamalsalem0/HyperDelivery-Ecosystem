import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';
import '../../entities/location.dart';
import '../../entities/ride.dart';
import '../../repositories/ride_repository.dart';

class CalculateFareUseCase implements UseCase<double, CalculateFareParams> {
  final RideRepository repository;

  CalculateFareUseCase(this.repository);

  @override
  Future<Either<Failure, double>> call(CalculateFareParams params) async {
    return await repository.calculateFare(
      pickupLocation: params.pickupLocation,
      dropoffLocation: params.dropoffLocation,
      vehicleType: params.vehicleType,
    );
  }
}

class CalculateFareParams extends Equatable {
  final Location pickupLocation;
  final Location dropoffLocation;
  final VehicleType vehicleType;

  const CalculateFareParams({
    required this.pickupLocation,
    required this.dropoffLocation,
    required this.vehicleType,
  });

  @override
  List<Object> get props => [pickupLocation, dropoffLocation, vehicleType];
}