import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/user.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const UserModel._();
  
  const factory UserModel({
    required String id,
    required String email,
    required String name,
    String? phoneNumber,
    String? profileImage,
    required String role,
    required String status,
    required DateTime createdAt,
    DateTime? updatedAt,
    String? vehicleType,
    String? vehiclePlate,
    String? licenseNumber,
    double? rating,
    int? totalTrips,
    List<String>? savedPlaces,
    String? preferredPaymentMethod,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  // تحويل من Model إلى Entity
  User toEntity() {
    return User(
      id: id,
      email: email,
      name: name,
      phoneNumber: phoneNumber,
      profileImage: profileImage,
      role: _roleFromString(role),
      status: _statusFromString(status),
      createdAt: createdAt,
      updatedAt: updatedAt,
      vehicleType: vehicleType,
      vehiclePlate: vehiclePlate,
      licenseNumber: licenseNumber,
      rating: rating,
      totalTrips: totalTrips,
      savedPlaces: savedPlaces,
      preferredPaymentMethod: preferredPaymentMethod,
    );
  }

  // تحويل من Entity إلى Model
  factory UserModel.fromEntity(User entity) {
    return UserModel(
      id: entity.id,
      email: entity.email,
      name: entity.name,
      phoneNumber: entity.phoneNumber,
      profileImage: entity.profileImage,
      role: entity.role.name,
      status: entity.status.name,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      vehicleType: entity.vehicleType,
      vehiclePlate: entity.vehiclePlate,
      licenseNumber: entity.licenseNumber,
      rating: entity.rating,
      totalTrips: entity.totalTrips,
      savedPlaces: entity.savedPlaces,
      preferredPaymentMethod: entity.preferredPaymentMethod,
    );
  }

  static UserRole _roleFromString(String role) {
    switch (role.toLowerCase()) {
      case 'customer':
        return UserRole.customer;
      case 'driver':
        return UserRole.driver;
      case 'admin':
        return UserRole.admin;
      default:
        return UserRole.customer;
    }
  }

  static UserStatus _statusFromString(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return UserStatus.active;
      case 'inactive':
        return UserStatus.inactive;
      case 'suspended':
        return UserStatus.suspended;
      case 'pending':
        return UserStatus.pending;
      default:
        return UserStatus.pending;
    }
  }
}