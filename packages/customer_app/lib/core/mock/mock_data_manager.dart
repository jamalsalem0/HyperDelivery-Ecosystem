import 'package:core/core.dart';

class MockDataManager {
  // Singleton
  static final MockDataManager _instance = MockDataManager._internal();
  factory MockDataManager() => _instance;
  MockDataManager._internal();

  // Mock Current User
  User? _currentUser;

  User get currentUser => _currentUser ?? _defaultUser;

  void setCurrentUser(User user) {
    _currentUser = user;
  }

  // Default User
  final User _defaultUser = User(
    id: 'user_001',
    email: 'customer@example.com',
    name: 'Ahmed Mohamed',
    phoneNumber: '+201234567890',
    profileImage: 'https://ui-avatars.com/api/?name=Ahmed+Mohamed&size=200',
    role: UserRole.customer,
    status: UserStatus.active,
    createdAt: DateTime.now().subtract(const Duration(days: 90)),
    rating: 4.8,
    totalTrips: 47,
  );

  // Mock Rides History
  static final List<Ride> mockRides = [
    Ride(
      id: 'ride_001',
      customerId: 'user_001',
      driverId: 'driver_001',
      pickupLocation: const Location(
        latitude: 30.0444,
        longitude: 31.2357,
        address: 'Cairo Tower, Zamalek, Cairo',
        placeName: 'Cairo Tower',
      ),
      dropoffLocation: const Location(
        latitude: 30.0478,
        longitude: 31.2336,
        address: 'Egyptian Museum, Tahrir Square, Cairo',
        placeName: 'Egyptian Museum',
      ),
      vehicleType: VehicleType.economy,
      status: RideStatus.completed,
      paymentMethod: PaymentMethod.cash,
      estimatedFare: 45.0,
      actualFare: 42.0,
      distance: 3.2,
      estimatedDuration: 15,
      actualDuration: 12,
      customerRating: 5.0,
      driverRating: 4.5,
      customerFeedback: 'Great driver, very professional!',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      acceptedAt: DateTime.now().subtract(const Duration(days: 2, hours: -1)),
      startedAt: DateTime.now().subtract(const Duration(days: 2, hours: -2)),
      completedAt: DateTime.now().subtract(const Duration(days: 2, hours: -3)),
    ),
    Ride(
      id: 'ride_002',
      customerId: 'user_001',
      driverId: 'driver_002',
      pickupLocation: const Location(
        latitude: 29.9792,
        longitude: 31.1342,
        address: 'Giza Pyramids, Giza',
        placeName: 'Pyramids of Giza',
      ),
      dropoffLocation: const Location(
        latitude: 30.0727,
        longitude: 31.3449,
        address: 'City Stars Mall, Nasr City, Cairo',
        placeName: 'City Stars',
      ),
      vehicleType: VehicleType.comfort,
      status: RideStatus.completed,
      paymentMethod: PaymentMethod.card,
      estimatedFare: 85.0,
      actualFare: 88.0,
      distance: 12.5,
      estimatedDuration: 35,
      actualDuration: 38,
      customerRating: 4.0,
      driverRating: 5.0,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      acceptedAt: DateTime.now().subtract(const Duration(days: 5, minutes: -3)),
      startedAt: DateTime.now().subtract(const Duration(days: 5, minutes: -8)),
      completedAt: DateTime.now().subtract(const Duration(days: 5, minutes: -46)),
    ),
    Ride(
      id: 'ride_003',
      customerId: 'user_001',
      pickupLocation: const Location(
        latitude: 30.0461,
        longitude: 31.2244,
        address: 'Zamalek, Cairo',
        placeName: 'Zamalek District',
      ),
      dropoffLocation: const Location(
        latitude: 30.0626,
        longitude: 31.2497,
        address: 'Heliopolis, Cairo',
        placeName: 'Heliopolis',
      ),
      vehicleType: VehicleType.economy,
      status: RideStatus.cancelled,
      paymentMethod: PaymentMethod.cash,
      estimatedFare: 35.0,
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
      cancelledAt: DateTime.now().subtract(const Duration(days: 7, minutes: -2)),
      cancellationReason: 'Changed my mind',
    ),
    Ride(
      id: 'ride_004',
      customerId: 'user_001',
      driverId: 'driver_003',
      pickupLocation: const Location(
        latitude: 30.0444,
        longitude: 31.2357,
        address: 'Downtown Cairo',
        placeName: 'Downtown',
      ),
      dropoffLocation: const Location(
        latitude: 30.0131,
        longitude: 31.2089,
        address: 'Maadi, Cairo',
        placeName: 'Maadi',
      ),
      vehicleType: VehicleType.premium,
      status: RideStatus.completed,
      paymentMethod: PaymentMethod.wallet,
      estimatedFare: 120.0,
      actualFare: 115.0,
      distance: 8.7,
      estimatedDuration: 25,
      actualDuration: 22,
      customerRating: 5.0,
      driverRating: 5.0,
      customerFeedback: 'Excellent service, luxury car!',
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
      acceptedAt: DateTime.now().subtract(const Duration(days: 10, minutes: -1)),
      startedAt: DateTime.now().subtract(const Duration(days: 10, minutes: -5)),
      completedAt: DateTime.now().subtract(const Duration(days: 10, minutes: -27)),
    ),
    Ride(
      id: 'ride_005',
      customerId: 'user_001',
      driverId: 'driver_001',
      pickupLocation: const Location(
        latitude: 30.0444,
        longitude: 31.2357,
        address: 'Cairo International Airport',
        placeName: 'Cairo Airport',
      ),
      dropoffLocation: const Location(
        latitude: 30.0444,
        longitude: 31.2357,
        address: 'New Cairo, Cairo',
        placeName: 'New Cairo',
      ),
      vehicleType: VehicleType.comfort,
      status: RideStatus.completed,
      paymentMethod: PaymentMethod.card,
      estimatedFare: 95.0,
      actualFare: 92.0,
      distance: 15.3,
      estimatedDuration: 30,
      actualDuration: 28,
      customerRating: 4.5,
      driverRating: 4.8,
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
      acceptedAt: DateTime.now().subtract(const Duration(days: 15, minutes: -2)),
      startedAt: DateTime.now().subtract(const Duration(days: 15, minutes: -7)),
      completedAt: DateTime.now().subtract(const Duration(days: 15, minutes: -35)),
    ),
  ];

  // Mock Drivers
  static final List<Map<String, dynamic>> mockDrivers = [
    {
      'id': 'driver_001',
      'name': 'Mohamed Ali',
      'rating': 4.8,
      'vehicleType': 'Toyota Corolla',
      'vehiclePlate': 'ABC 1234',
      'phoneNumber': '+201111111111',
      'photo': 'https://ui-avatars.com/api/?name=Mohamed+Ali&size=200',
    },
    {
      'id': 'driver_002',
      'name': 'Mahmoud Hassan',
      'rating': 4.9,
      'vehicleType': 'Honda Civic',
      'vehiclePlate': 'XYZ 5678',
      'phoneNumber': '+201222222222',
      'photo': 'https://ui-avatars.com/api/?name=Mahmoud+Hassan&size=200',
    },
    {
      'id': 'driver_003',
      'name': 'Ahmed Ibrahim',
      'rating': 5.0,
      'vehicleType': 'Mercedes E-Class',
      'vehiclePlate': 'LUX 9999',
      'phoneNumber': '+201333333333',
      'photo': 'https://ui-avatars.com/api/?name=Ahmed+Ibrahim&size=200',
    },
  ];

  // Get rides by status
  List<Ride> getRidesByStatus(RideStatus? status) {
    if (status == null) return mockRides;
    return mockRides.where((ride) => ride.status == status).toList();
  }

  // Get driver info
  Map<String, dynamic>? getDriverInfo(String driverId) {
    try {
      return mockDrivers.firstWhere((driver) => driver['id'] == driverId);
    } catch (e) {
      return null;
    }
  }

  // Get random driver for simulation
  Map<String, dynamic> getRandomDriver() {
    return mockDrivers[DateTime.now().millisecond % mockDrivers.length];
  }

  // Statistics
  int get totalTrips => mockRides.where((r) => r.status == RideStatus.completed).length;
  
  double get totalSpent => mockRides
      .where((r) => r.status == RideStatus.completed)
      .fold(0.0, (sum, ride) => sum + (ride.actualFare ?? 0));
  
  double get averageRating => mockRides
      .where((r) => r.customerRating != null)
      .fold(0.0, (sum, ride) => sum + ride.customerRating!) / 
      mockRides.where((r) => r.customerRating != null).length;
}