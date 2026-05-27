import 'package:equatable/equatable.dart';
import '../../../domain/entities/location.dart';
import '../../../domain/entities/ride.dart';

abstract class RideEvent extends Equatable {
  const RideEvent();

  @override
  List<Object?> get props => [];
}

class RequestRideEvent extends RideEvent {
  final String customerId;
  final Location pickupLocation;
  final Location dropoffLocation;
  final VehicleType vehicleType;
  final PaymentMethod paymentMethod;

  const RequestRideEvent({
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

class CancelRideEvent extends RideEvent {
  final String rideId;
  final String reason;

  const CancelRideEvent({
    required this.rideId,
    required this.reason,
  });

  @override
  List<Object> get props => [rideId, reason];
}

class CalculateFareEvent extends RideEvent {
  final Location pickupLocation;
  final Location dropoffLocation;
  final VehicleType vehicleType;

  const CalculateFareEvent({
    required this.pickupLocation,
    required this.dropoffLocation,
    required this.vehicleType,
  });

  @override
  List<Object> get props => [pickupLocation, dropoffLocation, vehicleType];
}

class AcceptRideEvent extends RideEvent {
  final String rideId;
  final String driverId;

  const AcceptRideEvent({
    required this.rideId,
    required this.driverId,
  });

  @override
  List<Object> get props => [rideId, driverId];
}

class StartRideEvent extends RideEvent {
  final String rideId;

  const StartRideEvent({required this.rideId});

  @override
  List<Object> get props => [rideId];
}

class CompleteRideEvent extends RideEvent {
  final String rideId;
  final double actualFare;
  final int actualDuration;

  const CompleteRideEvent({
    required this.rideId,
    required this.actualFare,
    required this.actualDuration,
  });

  @override
  List<Object> get props => [rideId, actualFare, actualDuration];
}

class LoadRideHistoryEvent extends RideEvent {
  final String userId;
  final int? limit;

  const LoadRideHistoryEvent({
    required this.userId,
    this.limit,
  });

  @override
  List<Object?> get props => [userId, limit];
}