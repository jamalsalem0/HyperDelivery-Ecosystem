import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/ride/request_ride_usecase.dart';
import '../../../domain/usecases/ride/accept_ride_usecase.dart';
import '../../../domain/usecases/ride/calculate_fare_usecase.dart';
import 'ride_event.dart';
import 'ride_state.dart';

class RideBloc extends Bloc<RideEvent, RideState> {
  final RequestRideUseCase requestRideUseCase;
  final AcceptRideUseCase acceptRideUseCase;
  final CalculateFareUseCase calculateFareUseCase;

  RideBloc({
    required this.requestRideUseCase,
    required this.acceptRideUseCase,
    required this.calculateFareUseCase,
  }) : super(const RideInitial()) {
    on<RequestRideEvent>(_onRequestRide);
    on<AcceptRideEvent>(_onAcceptRide);
    on<CalculateFareEvent>(_onCalculateFare);
  }

  Future<void> _onRequestRide(
    RequestRideEvent event,
    Emitter<RideState> emit,
  ) async {
    emit(const RideLoading());

    final result = await requestRideUseCase(
      RequestRideParams(
        customerId: event.customerId,
        pickupLocation: event.pickupLocation,
        dropoffLocation: event.dropoffLocation,
        vehicleType: event.vehicleType,
        paymentMethod: event.paymentMethod,
      ),
    );

    result.fold(
      (failure) => emit(RideError(message: failure.message)),
      (ride) => emit(RideRequested(ride: ride)),
    );
  }

  Future<void> _onAcceptRide(
    AcceptRideEvent event,
    Emitter<RideState> emit,
  ) async {
    emit(const RideLoading());

    final result = await acceptRideUseCase(
      AcceptRideParams(
        rideId: event.rideId,
        driverId: event.driverId,
      ),
    );

    result.fold(
      (failure) => emit(RideError(message: failure.message)),
      (ride) => emit(RideAccepted(ride: ride)),
    );
  }

  Future<void> _onCalculateFare(
    CalculateFareEvent event,
    Emitter<RideState> emit,
  ) async {
    emit(const RideLoading());

    final result = await calculateFareUseCase(
      CalculateFareParams(
        pickupLocation: event.pickupLocation,
        dropoffLocation: event.dropoffLocation,
        vehicleType: event.vehicleType,
      ),
    );

    result.fold(
      (failure) => emit(RideError(message: failure.message)),
      (fare) => emit(FareCalculated(fare: fare)),
    );
  }
}