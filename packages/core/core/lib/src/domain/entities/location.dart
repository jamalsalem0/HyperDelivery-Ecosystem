import 'package:equatable/equatable.dart';

class Location extends Equatable {
  final double latitude;
  final double longitude;
  final String? address;
  final String? placeId;
  final String? placeName;
  
  const Location({
    required this.latitude,
    required this.longitude,
    this.address,
    this.placeId,
    this.placeName,
  });
  
  @override
  List<Object?> get props => [latitude, longitude, address, placeId, placeName];
  
  Location copyWith({
    double? latitude,
    double? longitude,
    String? address,
    String? placeId,
    String? placeName,
  }) {
    return Location(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      address: address ?? this.address,
      placeId: placeId ?? this.placeId,
      placeName: placeName ?? this.placeName,
    );
  }
}