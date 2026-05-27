import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/location.dart';

part 'location_model.freezed.dart';
part 'location_model.g.dart';

@freezed
class LocationModel with _$LocationModel {
  const LocationModel._();
  
  const factory LocationModel({
    required double latitude,
    required double longitude,
    String? address,
    String? placeId,
    String? placeName,
  }) = _LocationModel;

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);

  Location toEntity() {
    return Location(
      latitude: latitude,
      longitude: longitude,
      address: address,
      placeId: placeId,
      placeName: placeName,
    );
  }

  factory LocationModel.fromEntity(Location entity) {
    return LocationModel(
      latitude: entity.latitude,
      longitude: entity.longitude,
      address: entity.address,
      placeId: entity.placeId,
      placeName: entity.placeName,
    );
  }
}