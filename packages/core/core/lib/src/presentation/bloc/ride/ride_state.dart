import 'package:equatable/equatable.dart';
import '../../../domain/entities/ride.dart';

abstract class RideState extends Equatable {
  const RideState();

  @override
  List<Object?> get props => [];
}

class RideInitial extends RideState {
  const RideInitial();
}

class RideLoading extends RideState {
  const RideLoading();
}

class RideRequested extends RideState {
  final Ride ride;

  const RideRequested({required this.ride});

  @override
  List<Object> get props => [ride];
}

class RideAccepted extends RideState {
  final Ride ride;

  const RideAccepted({required this.ride});

  @override
  List<Object> get props => [ride];
}

class RideStarted extends RideState {
  final Ride ride;

  const RideStarted({required this.ride});

  @override
  List<Object> get props => [ride];
}

class RideCompleted extends RideState {
  final Ride ride;

  const RideCompleted({required this.ride});

  @override
  List<Object> get props => [ride];
}

class RideCancelled extends RideState {
  const RideCancelled();
}

class FareCalculated extends RideState {
  final double fare;

  const FareCalculated({required this.fare});

  @override
  List<Object> get props => [fare];
}

class RideHistoryLoaded extends RideState {
  final List<Ride> rides;

  const RideHistoryLoaded({required this.rides});

  @override
  List<Object> get props => [rides];
}

class RideError extends RideState {
  final String message;

  const RideError({required this.message});

  @override
  List<Object> get props => [message];
}