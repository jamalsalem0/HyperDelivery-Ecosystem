import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';
import '../../entities/ride.dart';
import '../../entities/location.dart';
import '../../repositories/ride_repository.dart';

class RequestRideUseCase implements UseCase<Ride, RequestRideParams> {
  final RideRepository repository;

  RequestRideUseCase(this.repository);

  @override
  Future<Either<Failure, Ride>> call(RequestRideParams params) async {
    return await repository.requestRide(
      customerId: params.customerId,
      pickupLocation: params.pickupLocation,
      dropoffLocation: params.dropoffLocation,
      vehicleType: params.vehicleType,
      paymentMethod: params.paymentMethod,
    );
  }
}

class RequestRideParams extends Equatable {
  final String customerId;
  final Location pickupLocation;
  final Location dropoffLocation;
  final VehicleType vehicleType;
  final PaymentMethod paymentMethod;

  const RequestRideParams({
    required this.customerId,
    required this.pickupLocation,
    required this.dropoffLocation,
    required this.vehicleType,
    required this.paymentMethod,
  });

  @override
  List<Object> get props => [
        customerId,
        pickupLocation,
        dropoffLocation,
        vehicleType,
        paymentMethod,
      ];
}