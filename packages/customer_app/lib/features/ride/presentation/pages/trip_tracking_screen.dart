import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:core/core.dart';
import '../../../../config/routes/app_router.dart';
import '../widgets/driver_info_card.dart';
import '../widgets/trip_status_card.dart';

class TripTrackingScreen extends StatefulWidget {
  final String rideId;

  const TripTrackingScreen({
    Key? key,
    required this.rideId,
  }) : super(key: key);

  @override
  State<TripTrackingScreen> createState() => _TripTrackingScreenState();
}

class _TripTrackingScreenState extends State<TripTrackingScreen> {
  GoogleMapController? _mapController;
  
  // بيانات تجريبية - في التطبيق الحقيقي ستأتي من الـ API
  final _driverLocation = const LatLng(30.0444, 31.2357);
  final _pickupLocation = const LatLng(30.0500, 31.2400);
  final _dropoffLocation = const LatLng(30.0600, 31.2500);
  
  RideStatus _currentStatus = RideStatus.accepted;
  
  Set<Marker> _markers = {};
  Set<Polyline> _polylines = {};

  @override
  void initState() {
    super.initState();
    _setupMap();
    _simulateTripProgress();
  }

  void _setupMap() {
    _markers = {
      // Driver Marker
      Marker(
        markerId: const MarkerId('driver'),
        position: _driverLocation,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
        infoWindow: const InfoWindow(title: 'Driver'),
      ),
      // Pickup Marker
      Marker(
        markerId: const MarkerId('pickup'),
        position: _pickupLocation,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
        infoWindow: const InfoWindow(title: 'Pickup'),
      ),
      // Dropoff Marker
      Marker(
        markerId: const MarkerId('dropoff'),
        position: _dropoffLocation,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        infoWindow: const InfoWindow(title: 'Destination'),
      ),
    };

    // خط من السائق إلى نقطة الالتقاط
    _polylines = {
      Polyline(
        polylineId: const PolylineId('route'),
        points: [_driverLocation, _pickupLocation],
        color: AppColors.primary,
        width: 5,
      ),
    };
  }

  Future<void> _simulateTripProgress() async {
    // محاكاة تقدم الرحلة
    await Future.delayed(const Duration(seconds: 10));
    if (mounted) {
      setState(() => _currentStatus = RideStatus.driverArrived);
    }

    await Future.delayed(const Duration(seconds: 5));
    if (mounted) {
      setState(() => _currentStatus = RideStatus.started);
      _updateRouteToDestination();
    }

    await Future.delayed(const Duration(seconds: 15));
    if (mounted) {
      setState(() => _currentStatus = RideStatus.completed);
      context.go(AppRouter.rateRide, extra: widget.rideId);
    }
  }

  void _updateRouteToDestination() {
    setState(() {
      _polylines = {
        Polyline(
          polylineId: const PolylineId('route'),
          points: [_pickupLocation, _dropoffLocation],
          color: AppColors.primary,
          width: 5,
        ),
      };
    });
  }

  String _getStatusMessage() {
    switch (_currentStatus) {
      case RideStatus.requested:
        return 'Looking for driver...';
      case RideStatus.accepted:
        return 'Driver is on the way';
      case RideStatus.driverArrived:
        return 'Driver has arrived';
      case RideStatus.started:
        return 'Trip in progress';
      case RideStatus.completed:
        return 'Trip completed';
      case RideStatus.cancelled:
        return 'Trip cancelled';
    }
  }

  IconData _getStatusIcon() {
    switch (_currentStatus) {
      case RideStatus.requested:
        return Icons.search;
      case RideStatus.accepted:
        return Icons.directions_car;
      case RideStatus.driverArrived:
        return Icons.where_to_vote;
      case RideStatus.started:
        return Icons.navigation;
      case RideStatus.completed:
        return Icons.check_circle;
      case RideStatus.cancelled:
        return Icons.cancel;
    }
  }

  void _callDriver() {
    // TODO: Implement call functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Calling driver...')),
    );
  }

  void _messageDriver() {
    // TODO: Implement messaging functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening chat...')),
    );
  }

  void _cancelTrip() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel Trip?'),
        content: const Text(
          'Are you sure you want to cancel this trip? A cancellation fee may apply.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.go(AppRouter.home);
            },
            child: const Text(
              'Yes, Cancel',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Map
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: _driverLocation,
              zoom: 14,
            ),
            markers: _markers,
            polylines: _polylines,
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            onMapCreated: (controller) {
              _mapController = controller;
            },
          ),

          // Status Card
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            left: 16,
            right: 16,
            child: TripStatusCard(
              status: _currentStatus,
              message: _getStatusMessage(),
              icon: _getStatusIcon(),
            ),
          ),

          // Driver Info Card
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: DriverInfoCard(
              driverName: 'Ahmed Mohamed',
              driverRating: 4.8,
              vehicleName: 'Toyota Corolla',
              vehiclePlate: 'ABC 1234',
              estimatedTime: '5 min',
              onCall: _callDriver,
              onMessage: _messageDriver,
              onCancel: _currentStatus != RideStatus.started
                  ? _cancelTrip
                  : null,
            ),
          ),

          // My Location Button
          Positioned(
            right: 16,
            bottom: 280,
            child: FloatingActionButton(
              mini: true,
              onPressed: () {
                // TODO: Center on user location
              },
              child: const Icon(Icons.my_location),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }
}