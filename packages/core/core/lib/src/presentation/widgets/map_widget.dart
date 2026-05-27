import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../domain/entities/location.dart';

class MapWidget extends StatefulWidget {
  final Location? initialLocation;
  final Set<Marker> markers;
  final Set<Polyline> polylines;
  final Function(GoogleMapController)? onMapCreated;
  final Function(LatLng)? onTap;
  final bool myLocationEnabled;
  final bool myLocationButtonEnabled;
  final double zoom;

  const MapWidget({
    Key? key,
    this.initialLocation,
    this.markers = const {},
    this.polylines = const {},
    this.onMapCreated,
    this.onTap,
    this.myLocationEnabled = true,
    this.myLocationButtonEnabled = true,
    this.zoom = 15,
  }) : super(key: key);

  @override
  State<MapWidget> createState() => _MapWidgetState();
}

class _MapWidgetState extends State<MapWidget> {
  late GoogleMapController _mapController;

  @override
  Widget build(BuildContext context) {
    final initialPosition = widget.initialLocation != null
        ? LatLng(
            widget.initialLocation!.latitude,
            widget.initialLocation!.longitude,
          )
        : const LatLng(30.0444, 31.2357); // Cairo default

    return GoogleMap(
      initialCameraPosition: CameraPosition(
        target: initialPosition,
        zoom: widget.zoom,
      ),
      markers: widget.markers,
      polylines: widget.polylines,
      myLocationEnabled: widget.myLocationEnabled,
      myLocationButtonEnabled: widget.myLocationButtonEnabled,
      onMapCreated: (controller) {
        _mapController = controller;
        widget.onMapCreated?.call(controller);
      },
      onTap: widget.onTap,
      mapType: MapType.normal,
      zoomControlsEnabled: false,
    );
  }

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }
}