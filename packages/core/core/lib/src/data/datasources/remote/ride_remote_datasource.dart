import '../../../core/network/api_client.dart';
import '../../../domain/entities/location.dart';
import '../../../domain/entities/ride.dart';
import '../../models/location_model.dart';
import '../../models/ride_model.dart';

abstract class RideRemoteDataSource {
  Future<RideModel> requestRide({
    required String customerId,
    required Location pickupLocation,
    required Location dropoffLocation,
    required VehicleType vehicleType,
    required PaymentMethod paymentMethod,
  });

  Future<void> cancelRide({
    required String rideId,
    required String reason,
  });

  Future<double> calculateFare({
    required Location pickupLocation,
    required Location dropoffLocation,
    required VehicleType vehicleType,
  });

  Future<List<RideModel>> getNearbyRides({
    required String driverId,
    required Location currentLocation,
    required double radiusKm,
  });

  Future<RideModel> acceptRide({
    required String rideId,
    required String driverId,
  });

  Future<RideModel> startRide({required String rideId});

  Future<RideModel> completeRide({
    required String rideId,
    required double actualFare,
    required int actualDuration,
  });

  Future<RideModel> getRideById({required String rideId});

  Future<List<RideModel>> getRideHistory({
    required String userId,
    int? limit,
  });

  Future<void> rateRide({
    required String rideId,
    required double rating,
    String? feedback,
    required bool isCustomer,
  });
}

class RideRemoteDataSourceImpl implements RideRemoteDataSource {
  final ApiClient apiClient;

  RideRemoteDataSourceImpl(this.apiClient);

  @override
  Future<RideModel> requestRide({
    required String customerId,
    required Location pickupLocation,
    required Location dropoffLocation,
    required VehicleType vehicleType,
    required PaymentMethod paymentMethod,
  }) async {
    try {
      final response = await apiClient.post(
        '/rides/request',
        data: {
          'customerId': customerId,
          'pickupLocation': LocationModel.fromEntity(pickupLocation).toJson(),
          'dropoffLocation': LocationModel.fromEntity(dropoffLocation).toJson(),
          'vehicleType': vehicleType.name,
          'paymentMethod': paymentMethod.name,
        },
      );

      return RideModel.fromJson(response.data['ride']);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> cancelRide({
    required String rideId,
    required String reason,
  }) async {
    try {
      await apiClient.post(
        '/rides/$rideId/cancel',
        data: {'reason': reason},
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<double> calculateFare({
    required Location pickupLocation,
    required Location dropoffLocation,
    required VehicleType vehicleType,
  }) async {
    try {
      final response = await apiClient.post(
        '/rides/calculate-fare',
        data: {
          'pickupLocation': LocationModel.fromEntity(pickupLocation).toJson(),
          'dropoffLocation': LocationModel.fromEntity(dropoffLocation).toJson(),
          'vehicleType': vehicleType.name,
        },
      );

      return (response.data['fare'] as num).toDouble();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<RideModel>> getNearbyRides({
    required String driverId,
    required Location currentLocation,
    required double radiusKm,
  }) async {
    try {
      final response = await apiClient.get(
        '/rides/nearby',
        queryParameters: {
          'driverId': driverId,
          'latitude': currentLocation.latitude,
          'longitude': currentLocation.longitude,
          'radius': radiusKm,
        },
      );

      return (response.data['rides'] as List)
          .map((json) => RideModel.fromJson(json))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<RideModel> acceptRide({
    required String rideId,
    required String driverId,
  }) async {
    try {
      final response = await apiClient.post(
        '/rides/$rideId/accept',
        data: {'driverId': driverId},
      );

      return RideModel.fromJson(response.data['ride']);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<RideModel> startRide({required String rideId}) async {
    try {
      final response = await apiClient.post('/rides/$rideId/start');
      return RideModel.fromJson(response.data['ride']);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<RideModel> completeRide({
    required String rideId,
    required double actualFare,
    required int actualDuration,
  }) async {
    try {
      final response = await apiClient.post(
        '/rides/$rideId/complete',
        data: {
          'actualFare': actualFare,
          'actualDuration': actualDuration,
        },
      );

      return RideModel.fromJson(response.data['ride']);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<RideModel> getRideById({required String rideId}) async {
    try {
      final response = await apiClient.get('/rides/$rideId');
      return RideModel.fromJson(response.data['ride']);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<RideModel>> getRideHistory({
    required String userId,
    int? limit,
  }) async {
    try {
      final response = await apiClient.get(
        '/rides/history',
        queryParameters: {
          'userId': userId,
          if (limit != null) 'limit': limit,
        },
      );

      return (response.data['rides'] as List)
          .map((json) => RideModel.fromJson(json))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> rateRide({
    required String rideId,
    required double rating,
    String? feedback,
    required bool isCustomer,
  }) async {
    try {
      await apiClient.post(
        '/rides/$rideId/rate',
        data: {
          'rating': rating,
          if (feedback != null) 'feedback': feedback,
          'isCustomer': isCustomer,
        },
      );
    } catch (e) {
      rethrow;
    }
  }
}