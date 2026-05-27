import 'package:equatable/equatable.dart';
import 'location.dart';
import 'user.dart';

enum RideStatus {
  requested,
  accepted,
  driverArrived,
  started,
  completed,
  cancelled,
}

enum VehicleType {
  economy,
  comfort,
  premium,
}

enum PaymentMethod {
  cash,
  card,
  wallet,
}

class Ride extends Equatable {
  final String id;
  final String customerId;
  final String? driverId;
  final Location pickupLocation;
  final Location dropoffLocation;
  final VehicleType vehicleType;
  final RideStatus status;
  final PaymentMethod paymentMethod;
  final double? estimatedFare;
  final double? actualFare;
  final double? distance; // in kilometers
  final int? estimatedDuration; // in minutes
  final int? actualDuration; // in minutes
  final double? customerRating;
  final double? driverRating;
  final String? customerFeedback;
  final String? driverFeedback;
  final DateTime createdAt;
  final DateTime? acceptedAt;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final DateTime? cancelledAt;
  final String? cancellationReason;
  
  const Ride({
    required this.id,
    required this.customerId,
    this.driverId,
    required this.pickupLocation,
    required this.dropoffLocation,
    required this.vehicleType,
    required this.status,
    required this.paymentMethod,
    this.estimatedFare,
    this.actualFare,
    this.distance,
    this.estimatedDuration,
    this.actualDuration,
    this.customerRating,
    this.driverRating,
    this.customerFeedback,
    this.driverFeedback,
    required this.createdAt,
    this.acceptedAt,
    this.startedAt,
    this.completedAt,
    this.cancelledAt,
    this.cancellationReason,
  });
  
  @override
  List<Object?> get props => [
        id,
        customerId,
        driverId,
        pickupLocation,
        dropoffLocation,
        vehicleType,
        status,
        paymentMethod,
        estimatedFare,
        actualFare,
        distance,
        estimatedDuration,
        actualDuration,
        customerRating,
        driverRating,
        customerFeedback,
        driverFeedback,
        createdAt,
        acceptedAt,
        startedAt,
        completedAt,
        cancelledAt,
        cancellationReason,
      ];
  
  Ride copyWith({
    String? id,
    String? customerId,
    String? driverId,
    Location? pickupLocation,
    Location? dropoffLocation,
    VehicleType? vehicleType,
    RideStatus? status,
    PaymentMethod? paymentMethod,
    double? estimatedFare,
    double? actualFare,
    double? distance,
    int? estimatedDuration,
    int? actualDuration,
    double? customerRating,
    double? driverRating,
    String? customerFeedback,
    String? driverFeedback,
    DateTime? createdAt,
    DateTime? acceptedAt,
    DateTime? startedAt,
    DateTime? completedAt,
    DateTime? cancelledAt,
    String? cancellationReason,
  }) {
    return Ride(
      id: id ?? this.id,
      customerId: customerId ?? this.customerId,
      driverId: driverId ?? this.driverId,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      dropoffLocation: dropoffLocation ?? this.dropoffLocation,
      vehicleType: vehicleType ?? this.vehicleType,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      estimatedFare: estimatedFare ?? this.estimatedFare,
      actualFare: actualFare ?? this.actualFare,
      distance: distance ?? this.distance,
      estimatedDuration: estimatedDuration ?? this.estimatedDuration,
      actualDuration: actualDuration ?? this.actualDuration,
      customerRating: customerRating ?? this.customerRating,
      driverRating: driverRating ?? this.driverRating,
      customerFeedback: customerFeedback ?? this.customerFeedback,
      driverFeedback: driverFeedback ?? this.driverFeedback,
      createdAt: createdAt ?? this.createdAt,
      acceptedAt: acceptedAt ?? this.acceptedAt,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      cancelledAt: cancelledAt ?? this.cancelledAt,
      cancellationReason: cancellationReason ?? this.cancellationReason,
    );
  }
}