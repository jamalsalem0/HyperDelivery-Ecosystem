// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ride_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RideModelImpl _$$RideModelImplFromJson(Map<String, dynamic> json) =>
    _$RideModelImpl(
      id: json['id'] as String,
      customerId: json['customerId'] as String,
      driverId: json['driverId'] as String?,
      pickupLocation: LocationModel.fromJson(
          json['pickupLocation'] as Map<String, dynamic>),
      dropoffLocation: LocationModel.fromJson(
          json['dropoffLocation'] as Map<String, dynamic>),
      vehicleType: json['vehicleType'] as String,
      status: json['status'] as String,
      paymentMethod: json['paymentMethod'] as String,
      estimatedFare: (json['estimatedFare'] as num?)?.toDouble(),
      actualFare: (json['actualFare'] as num?)?.toDouble(),
      distance: (json['distance'] as num?)?.toDouble(),
      estimatedDuration: (json['estimatedDuration'] as num?)?.toInt(),
      actualDuration: (json['actualDuration'] as num?)?.toInt(),
      customerRating: (json['customerRating'] as num?)?.toDouble(),
      driverRating: (json['driverRating'] as num?)?.toDouble(),
      customerFeedback: json['customerFeedback'] as String?,
      driverFeedback: json['driverFeedback'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      acceptedAt: json['acceptedAt'] == null
          ? null
          : DateTime.parse(json['acceptedAt'] as String),
      startedAt: json['startedAt'] == null
          ? null
          : DateTime.parse(json['startedAt'] as String),
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
      cancelledAt: json['cancelledAt'] == null
          ? null
          : DateTime.parse(json['cancelledAt'] as String),
      cancellationReason: json['cancellationReason'] as String?,
    );

Map<String, dynamic> _$$RideModelImplToJson(_$RideModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'customerId': instance.customerId,
      'driverId': instance.driverId,
      'pickupLocation': instance.pickupLocation,
      'dropoffLocation': instance.dropoffLocation,
      'vehicleType': instance.vehicleType,
      'status': instance.status,
      'paymentMethod': instance.paymentMethod,
      'estimatedFare': instance.estimatedFare,
      'actualFare': instance.actualFare,
      'distance': instance.distance,
      'estimatedDuration': instance.estimatedDuration,
      'actualDuration': instance.actualDuration,
      'customerRating': instance.customerRating,
      'driverRating': instance.driverRating,
      'customerFeedback': instance.customerFeedback,
      'driverFeedback': instance.driverFeedback,
      'createdAt': instance.createdAt.toIso8601String(),
      'acceptedAt': instance.acceptedAt?.toIso8601String(),
      'startedAt': instance.startedAt?.toIso8601String(),
      'completedAt': instance.completedAt?.toIso8601String(),
      'cancelledAt': instance.cancelledAt?.toIso8601String(),
      'cancellationReason': instance.cancellationReason,
    };
