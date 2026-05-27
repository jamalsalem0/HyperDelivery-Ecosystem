import 'package:core/core.dart';

class MockData {
  static final List<Ride> mockRides = [
    Ride(
      id: '1',
      customerId: 'user1',
      driverId: 'driver1',
      pickupLocation: Location(
        latitude: 30.0444,
        longitude: 31.2357,
        address: 'Cairo, Egypt',
      ),
      dropoffLocation: Location(
        latitude: 30.0500,
        longitude: 31.2400,
        address: 'Giza, Egypt',
      ),
      vehicleType: VehicleType.economy,
      status: RideStatus.completed,
      paymentMethod: PaymentMethod.cash,
      actualFare: 50.0,
      createdAt: DateTime.now().subtract(Duration(days: 2)),
    ),
    // المزيد...
  ];
}