// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ride_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RideModel _$RideModelFromJson(Map<String, dynamic> json) {
  return _RideModel.fromJson(json);
}

/// @nodoc
mixin _$RideModel {
  String get id => throw _privateConstructorUsedError;
  String get customerId => throw _privateConstructorUsedError;
  String? get driverId => throw _privateConstructorUsedError;
  LocationModel get pickupLocation => throw _privateConstructorUsedError;
  LocationModel get dropoffLocation => throw _privateConstructorUsedError;
  String get vehicleType => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get paymentMethod => throw _privateConstructorUsedError;
  double? get estimatedFare => throw _privateConstructorUsedError;
  double? get actualFare => throw _privateConstructorUsedError;
  double? get distance => throw _privateConstructorUsedError;
  int? get estimatedDuration => throw _privateConstructorUsedError;
  int? get actualDuration => throw _privateConstructorUsedError;
  double? get customerRating => throw _privateConstructorUsedError;
  double? get driverRating => throw _privateConstructorUsedError;
  String? get customerFeedback => throw _privateConstructorUsedError;
  String? get driverFeedback => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get acceptedAt => throw _privateConstructorUsedError;
  DateTime? get startedAt => throw _privateConstructorUsedError;
  DateTime? get completedAt => throw _privateConstructorUsedError;
  DateTime? get cancelledAt => throw _privateConstructorUsedError;
  String? get cancellationReason => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RideModelCopyWith<RideModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RideModelCopyWith<$Res> {
  factory $RideModelCopyWith(RideModel value, $Res Function(RideModel) then) =
      _$RideModelCopyWithImpl<$Res, RideModel>;
  @useResult
  $Res call(
      {String id,
      String customerId,
      String? driverId,
      LocationModel pickupLocation,
      LocationModel dropoffLocation,
      String vehicleType,
      String status,
      String paymentMethod,
      double? estimatedFare,
      double? actualFare,
      double? distance,
      int? estimatedDuration,
      int? actualDuration,
      double? customerRating,
      double? driverRating,
      String? customerFeedback,
      String? driverFeedback,
      DateTime createdAt,
      DateTime? acceptedAt,
      DateTime? startedAt,
      DateTime? completedAt,
      DateTime? cancelledAt,
      String? cancellationReason});

  $LocationModelCopyWith<$Res> get pickupLocation;
  $LocationModelCopyWith<$Res> get dropoffLocation;
}

/// @nodoc
class _$RideModelCopyWithImpl<$Res, $Val extends RideModel>
    implements $RideModelCopyWith<$Res> {
  _$RideModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? customerId = null,
    Object? driverId = freezed,
    Object? pickupLocation = null,
    Object? dropoffLocation = null,
    Object? vehicleType = null,
    Object? status = null,
    Object? paymentMethod = null,
    Object? estimatedFare = freezed,
    Object? actualFare = freezed,
    Object? distance = freezed,
    Object? estimatedDuration = freezed,
    Object? actualDuration = freezed,
    Object? customerRating = freezed,
    Object? driverRating = freezed,
    Object? customerFeedback = freezed,
    Object? driverFeedback = freezed,
    Object? createdAt = null,
    Object? acceptedAt = freezed,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? cancelledAt = freezed,
    Object? cancellationReason = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      driverId: freezed == driverId
          ? _value.driverId
          : driverId // ignore: cast_nullable_to_non_nullable
              as String?,
      pickupLocation: null == pickupLocation
          ? _value.pickupLocation
          : pickupLocation // ignore: cast_nullable_to_non_nullable
              as LocationModel,
      dropoffLocation: null == dropoffLocation
          ? _value.dropoffLocation
          : dropoffLocation // ignore: cast_nullable_to_non_nullable
              as LocationModel,
      vehicleType: null == vehicleType
          ? _value.vehicleType
          : vehicleType // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      estimatedFare: freezed == estimatedFare
          ? _value.estimatedFare
          : estimatedFare // ignore: cast_nullable_to_non_nullable
              as double?,
      actualFare: freezed == actualFare
          ? _value.actualFare
          : actualFare // ignore: cast_nullable_to_non_nullable
              as double?,
      distance: freezed == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double?,
      estimatedDuration: freezed == estimatedDuration
          ? _value.estimatedDuration
          : estimatedDuration // ignore: cast_nullable_to_non_nullable
              as int?,
      actualDuration: freezed == actualDuration
          ? _value.actualDuration
          : actualDuration // ignore: cast_nullable_to_non_nullable
              as int?,
      customerRating: freezed == customerRating
          ? _value.customerRating
          : customerRating // ignore: cast_nullable_to_non_nullable
              as double?,
      driverRating: freezed == driverRating
          ? _value.driverRating
          : driverRating // ignore: cast_nullable_to_non_nullable
              as double?,
      customerFeedback: freezed == customerFeedback
          ? _value.customerFeedback
          : customerFeedback // ignore: cast_nullable_to_non_nullable
              as String?,
      driverFeedback: freezed == driverFeedback
          ? _value.driverFeedback
          : driverFeedback // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      acceptedAt: freezed == acceptedAt
          ? _value.acceptedAt
          : acceptedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      cancelledAt: freezed == cancelledAt
          ? _value.cancelledAt
          : cancelledAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      cancellationReason: freezed == cancellationReason
          ? _value.cancellationReason
          : cancellationReason // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $LocationModelCopyWith<$Res> get pickupLocation {
    return $LocationModelCopyWith<$Res>(_value.pickupLocation, (value) {
      return _then(_value.copyWith(pickupLocation: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $LocationModelCopyWith<$Res> get dropoffLocation {
    return $LocationModelCopyWith<$Res>(_value.dropoffLocation, (value) {
      return _then(_value.copyWith(dropoffLocation: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RideModelImplCopyWith<$Res>
    implements $RideModelCopyWith<$Res> {
  factory _$$RideModelImplCopyWith(
          _$RideModelImpl value, $Res Function(_$RideModelImpl) then) =
      __$$RideModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String customerId,
      String? driverId,
      LocationModel pickupLocation,
      LocationModel dropoffLocation,
      String vehicleType,
      String status,
      String paymentMethod,
      double? estimatedFare,
      double? actualFare,
      double? distance,
      int? estimatedDuration,
      int? actualDuration,
      double? customerRating,
      double? driverRating,
      String? customerFeedback,
      String? driverFeedback,
      DateTime createdAt,
      DateTime? acceptedAt,
      DateTime? startedAt,
      DateTime? completedAt,
      DateTime? cancelledAt,
      String? cancellationReason});

  @override
  $LocationModelCopyWith<$Res> get pickupLocation;
  @override
  $LocationModelCopyWith<$Res> get dropoffLocation;
}

/// @nodoc
class __$$RideModelImplCopyWithImpl<$Res>
    extends _$RideModelCopyWithImpl<$Res, _$RideModelImpl>
    implements _$$RideModelImplCopyWith<$Res> {
  __$$RideModelImplCopyWithImpl(
      _$RideModelImpl _value, $Res Function(_$RideModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? customerId = null,
    Object? driverId = freezed,
    Object? pickupLocation = null,
    Object? dropoffLocation = null,
    Object? vehicleType = null,
    Object? status = null,
    Object? paymentMethod = null,
    Object? estimatedFare = freezed,
    Object? actualFare = freezed,
    Object? distance = freezed,
    Object? estimatedDuration = freezed,
    Object? actualDuration = freezed,
    Object? customerRating = freezed,
    Object? driverRating = freezed,
    Object? customerFeedback = freezed,
    Object? driverFeedback = freezed,
    Object? createdAt = null,
    Object? acceptedAt = freezed,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? cancelledAt = freezed,
    Object? cancellationReason = freezed,
  }) {
    return _then(_$RideModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      driverId: freezed == driverId
          ? _value.driverId
          : driverId // ignore: cast_nullable_to_non_nullable
              as String?,
      pickupLocation: null == pickupLocation
          ? _value.pickupLocation
          : pickupLocation // ignore: cast_nullable_to_non_nullable
              as LocationModel,
      dropoffLocation: null == dropoffLocation
          ? _value.dropoffLocation
          : dropoffLocation // ignore: cast_nullable_to_non_nullable
              as LocationModel,
      vehicleType: null == vehicleType
          ? _value.vehicleType
          : vehicleType // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      estimatedFare: freezed == estimatedFare
          ? _value.estimatedFare
          : estimatedFare // ignore: cast_nullable_to_non_nullable
              as double?,
      actualFare: freezed == actualFare
          ? _value.actualFare
          : actualFare // ignore: cast_nullable_to_non_nullable
              as double?,
      distance: freezed == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double?,
      estimatedDuration: freezed == estimatedDuration
          ? _value.estimatedDuration
          : estimatedDuration // ignore: cast_nullable_to_non_nullable
              as int?,
      actualDuration: freezed == actualDuration
          ? _value.actualDuration
          : actualDuration // ignore: cast_nullable_to_non_nullable
              as int?,
      customerRating: freezed == customerRating
          ? _value.customerRating
          : customerRating // ignore: cast_nullable_to_non_nullable
              as double?,
      driverRating: freezed == driverRating
          ? _value.driverRating
          : driverRating // ignore: cast_nullable_to_non_nullable
              as double?,
      customerFeedback: freezed == customerFeedback
          ? _value.customerFeedback
          : customerFeedback // ignore: cast_nullable_to_non_nullable
              as String?,
      driverFeedback: freezed == driverFeedback
          ? _value.driverFeedback
          : driverFeedback // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      acceptedAt: freezed == acceptedAt
          ? _value.acceptedAt
          : acceptedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      cancelledAt: freezed == cancelledAt
          ? _value.cancelledAt
          : cancelledAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      cancellationReason: freezed == cancellationReason
          ? _value.cancellationReason
          : cancellationReason // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RideModelImpl extends _RideModel {
  const _$RideModelImpl(
      {required this.id,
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
      this.cancellationReason})
      : super._();

  factory _$RideModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RideModelImplFromJson(json);

  @override
  final String id;
  @override
  final String customerId;
  @override
  final String? driverId;
  @override
  final LocationModel pickupLocation;
  @override
  final LocationModel dropoffLocation;
  @override
  final String vehicleType;
  @override
  final String status;
  @override
  final String paymentMethod;
  @override
  final double? estimatedFare;
  @override
  final double? actualFare;
  @override
  final double? distance;
  @override
  final int? estimatedDuration;
  @override
  final int? actualDuration;
  @override
  final double? customerRating;
  @override
  final double? driverRating;
  @override
  final String? customerFeedback;
  @override
  final String? driverFeedback;
  @override
  final DateTime createdAt;
  @override
  final DateTime? acceptedAt;
  @override
  final DateTime? startedAt;
  @override
  final DateTime? completedAt;
  @override
  final DateTime? cancelledAt;
  @override
  final String? cancellationReason;

  @override
  String toString() {
    return 'RideModel(id: $id, customerId: $customerId, driverId: $driverId, pickupLocation: $pickupLocation, dropoffLocation: $dropoffLocation, vehicleType: $vehicleType, status: $status, paymentMethod: $paymentMethod, estimatedFare: $estimatedFare, actualFare: $actualFare, distance: $distance, estimatedDuration: $estimatedDuration, actualDuration: $actualDuration, customerRating: $customerRating, driverRating: $driverRating, customerFeedback: $customerFeedback, driverFeedback: $driverFeedback, createdAt: $createdAt, acceptedAt: $acceptedAt, startedAt: $startedAt, completedAt: $completedAt, cancelledAt: $cancelledAt, cancellationReason: $cancellationReason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RideModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.driverId, driverId) ||
                other.driverId == driverId) &&
            (identical(other.pickupLocation, pickupLocation) ||
                other.pickupLocation == pickupLocation) &&
            (identical(other.dropoffLocation, dropoffLocation) ||
                other.dropoffLocation == dropoffLocation) &&
            (identical(other.vehicleType, vehicleType) ||
                other.vehicleType == vehicleType) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.estimatedFare, estimatedFare) ||
                other.estimatedFare == estimatedFare) &&
            (identical(other.actualFare, actualFare) ||
                other.actualFare == actualFare) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.estimatedDuration, estimatedDuration) ||
                other.estimatedDuration == estimatedDuration) &&
            (identical(other.actualDuration, actualDuration) ||
                other.actualDuration == actualDuration) &&
            (identical(other.customerRating, customerRating) ||
                other.customerRating == customerRating) &&
            (identical(other.driverRating, driverRating) ||
                other.driverRating == driverRating) &&
            (identical(other.customerFeedback, customerFeedback) ||
                other.customerFeedback == customerFeedback) &&
            (identical(other.driverFeedback, driverFeedback) ||
                other.driverFeedback == driverFeedback) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.acceptedAt, acceptedAt) ||
                other.acceptedAt == acceptedAt) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.cancelledAt, cancelledAt) ||
                other.cancelledAt == cancelledAt) &&
            (identical(other.cancellationReason, cancellationReason) ||
                other.cancellationReason == cancellationReason));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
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
        cancellationReason
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RideModelImplCopyWith<_$RideModelImpl> get copyWith =>
      __$$RideModelImplCopyWithImpl<_$RideModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RideModelImplToJson(
      this,
    );
  }
}

abstract class _RideModel extends RideModel {
  const factory _RideModel(
      {required final String id,
      required final String customerId,
      final String? driverId,
      required final LocationModel pickupLocation,
      required final LocationModel dropoffLocation,
      required final String vehicleType,
      required final String status,
      required final String paymentMethod,
      final double? estimatedFare,
      final double? actualFare,
      final double? distance,
      final int? estimatedDuration,
      final int? actualDuration,
      final double? customerRating,
      final double? driverRating,
      final String? customerFeedback,
      final String? driverFeedback,
      required final DateTime createdAt,
      final DateTime? acceptedAt,
      final DateTime? startedAt,
      final DateTime? completedAt,
      final DateTime? cancelledAt,
      final String? cancellationReason}) = _$RideModelImpl;
  const _RideModel._() : super._();

  factory _RideModel.fromJson(Map<String, dynamic> json) =
      _$RideModelImpl.fromJson;

  @override
  String get id;
  @override
  String get customerId;
  @override
  String? get driverId;
  @override
  LocationModel get pickupLocation;
  @override
  LocationModel get dropoffLocation;
  @override
  String get vehicleType;
  @override
  String get status;
  @override
  String get paymentMethod;
  @override
  double? get estimatedFare;
  @override
  double? get actualFare;
  @override
  double? get distance;
  @override
  int? get estimatedDuration;
  @override
  int? get actualDuration;
  @override
  double? get customerRating;
  @override
  double? get driverRating;
  @override
  String? get customerFeedback;
  @override
  String? get driverFeedback;
  @override
  DateTime get createdAt;
  @override
  DateTime? get acceptedAt;
  @override
  DateTime? get startedAt;
  @override
  DateTime? get completedAt;
  @override
  DateTime? get cancelledAt;
  @override
  String? get cancellationReason;
  @override
  @JsonKey(ignore: true)
  _$$RideModelImplCopyWith<_$RideModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
