import 'package:equatable/equatable.dart';

enum UserRole { customer, driver, admin }

enum UserStatus { active, inactive, suspended, pending }

class User extends Equatable {
  final String id;
  final String email;
  final String name;
  final String? phoneNumber;
  final String? profileImage;
  final UserRole role;
  final UserStatus status;
  final DateTime createdAt;
  final DateTime? updatedAt;
  
  // Driver specific
  final String? vehicleType;
  final String? vehiclePlate;
  final String? licenseNumber;
  final double? rating;
  final int? totalTrips;
  
  // Customer specific
  final List<String>? savedPlaces;
  final String? preferredPaymentMethod;
  
  const User({
    required this.id,
    required this.email,
    required this.name,
    this.phoneNumber,
    this.profileImage,
    required this.role,
    required this.status,
    required this.createdAt,
    this.updatedAt,
    this.vehicleType,
    this.vehiclePlate,
    this.licenseNumber,
    this.rating,
    this.totalTrips,
    this.savedPlaces,
    this.preferredPaymentMethod,
  });
  
  @override
  List<Object?> get props => [
        id,
        email,
        name,
        phoneNumber,
        profileImage,
        role,
        status,
        createdAt,
        updatedAt,
        vehicleType,
        vehiclePlate,
        licenseNumber,
        rating,
        totalTrips,
        savedPlaces,
        preferredPaymentMethod,
      ];
  
  User copyWith({
    String? id,
    String? email,
    String? name,
    String? phoneNumber,
    String? profileImage,
    UserRole? role,
    UserStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? vehicleType,
    String? vehiclePlate,
    String? licenseNumber,
    double? rating,
    int? totalTrips,
    List<String>? savedPlaces,
    String? preferredPaymentMethod,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImage: profileImage ?? this.profileImage,
      role: role ?? this.role,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      vehicleType: vehicleType ?? this.vehicleType,
      vehiclePlate: vehiclePlate ?? this.vehiclePlate,
      licenseNumber: licenseNumber ?? this.licenseNumber,
      rating: rating ?? this.rating,
      totalTrips: totalTrips ?? this.totalTrips,
      savedPlaces: savedPlaces ?? this.savedPlaces,
      preferredPaymentMethod: preferredPaymentMethod ?? this.preferredPaymentMethod,
    );
  }
}