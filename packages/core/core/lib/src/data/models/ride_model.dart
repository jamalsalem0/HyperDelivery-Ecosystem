import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/ride.dart';
import 'location_model.dart';

part 'ride_model.freezed.dart';
part 'ride_model.g.dart';

@freezed
class RideModel with _$RideModel {
  const RideModel._();
  
  const factory RideModel({
    required String id,
    required String customerId,
    String? driverId,
    required LocationModel pickupLocation,
    required LocationModel dropoffLocation,
    required String vehicleType,
    required String status,
    required String paymentMethod,
    double? estimatedFare,
    double? actualFare,
    double? distance,
    int? estimatedDuration,
    int? actualDuration,
    double? customerRating,
    double? driverRating,
    String? customerFeedback,
    String? driverFeedback,
    required DateTime createdAt,
    DateTime? acceptedAt,
    DateTime? startedAt,
    DateTime? completedAt,
    DateTime? cancelledAt,
    String? cancellationReason,
  }) = _RideModel;

  factory RideModel.fromJson(Map<String, dynamic> json) =>
      _$RideModelFromJson(json);

  Ride toEntity() {
    return Ride(
      id: id,
      customerId: customerId,
      driverId: driverId,
      pickupLocation: pickupLocation.toEntity(),
      dropoffLocation: dropoffLocation.toEntity(),
      vehicleType: _vehicleTypeFromString(vehicleType),
      status: _statusFromString(status),
      paymentMethod: _paymentMethodFromString(paymentMethod),
      estimatedFare: estimatedFare,
      actualFare: actualFare,
      distance: distance,
      estimatedDuration: estimatedDuration,
      actualDuration: actualDuration,
      customerRating: customerRating,
      driverRating: driverRating,
      customerFeedback: customerFeedback,
      driverFeedback: driverFeedback,
      createdAt: createdAt,
      acceptedAt: acceptedAt,
      startedAt: startedAt,
      completedAt: completedAt,
      cancelledAt: cancelledAt,
      cancellationReason: cancellationReason,
    );
  }

  factory RideModel.fromEntity(Ride entity) {
    return RideModel(
      id: entity.id,
      customerId: entity.customerId,
      driverId: entity.driverId,
      pickupLocation: LocationModel.fromEntity(entity.pickupLocation),
      dropoffLocation: LocationModel.fromEntity(entity.dropoffLocation),
      vehicleType: entity.vehicleType.name,
      status: entity.status.name,
      paymentMethod: entity.paymentMethod.name,
      estimatedFare: entity.estimatedFare,
      actualFare: entity.actualFare,
      distance: entity.distance,
      estimatedDuration: entity.estimatedDuration,
      actualDuration: entity.actualDuration,
      customerRating: entity.customerRating,
      driverRating: entity.driverRating,
      customerFeedback: entity.customerFeedback,
      driverFeedback: entity.driverFeedback,
      createdAt: entity.createdAt,
      acceptedAt: entity.acceptedAt,
      startedAt: entity.startedAt,
      completedAt: entity.completedAt,
      cancelledAt: entity.cancelledAt,
      cancellationReason: entity.cancellationReason,
    );
  }

  static VehicleType _vehicleTypeFromString(String type) {
    switch (type.toLowerCase()) {
      case 'economy':
        return VehicleType.economy;
      case 'comfort':
        return VehicleType.comfort;
      case 'premium':
        return VehicleType.premium;
      default:
        return VehicleType.economy;
    }
  }

  static RideStatus _statusFromString(String status) {
    switch (status.toLowerCase()) {
      case 'requested':
        return RideStatus.requested;
      case 'accepted':
        return RideStatus.accepted;
      case 'driverarrived':
        return RideStatus.driverArrived;
      case 'started':
        return RideStatus.started;
      case 'completed':
        return RideStatus.completed;
      case 'cancelled':
        return RideStatus.cancelled;
      default:
        return RideStatus.requested;
    }
  }

  static PaymentMethod _paymentMethodFromString(String method) {
    switch (method.toLowerCase()) {
      case 'cash':
        return PaymentMethod.cash;
      case 'card':
        return PaymentMethod.card;
      case 'wallet':
        return PaymentMethod.wallet;
      default:
        return PaymentMethod.cash;
    }
  }
}