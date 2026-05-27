import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';
import '../../entities/ride.dart';
import '../../repositories/ride_repository.dart';

class AcceptRideUseCase implements UseCase<Ride, AcceptRideParams> {
  final RideRepository repository;

  AcceptRideUseCase(this.repository);

  @override
  Future<Either<Failure, Ride>> call(AcceptRideParams params) async {
    return await repository.acceptRide(
      rideId: params.rideId,
      driverId: params.driverId,
    );
  }
}

class AcceptRideParams extends Equatable {
  final String rideId;
  final String driverId;

  const AcceptRideParams({
    required this.rideId,
    required this.driverId,
  });

  @override
  List<Object> get props => [rideId, driverId];
}