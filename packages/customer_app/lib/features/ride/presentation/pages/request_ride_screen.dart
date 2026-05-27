import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:core/core.dart';
import '../../../../config/routes/app_router.dart';
import '../widgets/vehicle_type_card.dart';
import '../widgets/payment_method_card.dart';
import '../../../../core/mock/mock_data_manager.dart';

class RequestRideScreen extends StatefulWidget {
  final Location? pickupLocation;
  final Location? dropoffLocation;

  const RequestRideScreen({
    Key? key,
    this.pickupLocation,
    this.dropoffLocation,
  }) : super(key: key);

  @override
  State<RequestRideScreen> createState() => _RequestRideScreenState();
}

class _RequestRideScreenState extends State<RequestRideScreen> {
  VehicleType _selectedVehicleType = VehicleType.economy;
  PaymentMethod _selectedPaymentMethod = PaymentMethod.cash;
  double? _estimatedFare;
  int? _estimatedTime;
  double? _distance;
  bool _isCalculating = false;

  @override
  void initState() {
    super.initState();
    _calculateFare();
  }

  Future<void> _calculateFare() async {
    if (widget.pickupLocation == null || widget.dropoffLocation == null) {
      return;
    }

    setState(() => _isCalculating = true);

    // Simulate calculation
    await Future.delayed(const Duration(seconds: 1));

    // Calculate distance (simplified)
    final lat1 = widget.pickupLocation!.latitude;
    final lon1 = widget.pickupLocation!.longitude;
    final lat2 = widget.dropoffLocation!.latitude;
    final lon2 = widget.dropoffLocation!.longitude;

    // Simple distance calculation (not accurate, just for demo)
    final distance = _calculateDistance(lat1, lon1, lat2, lon2);

    // Calculate fare based on vehicle type
    double baseFare = 10.0;
    double perKmRate = 5.0;

    switch (_selectedVehicleType) {
      case VehicleType.economy:
        baseFare = 10.0;
        perKmRate = 5.0;
        break;
      case VehicleType.comfort:
        baseFare = 15.0;
        perKmRate = 7.5;
        break;
      case VehicleType.premium:
        baseFare = 25.0;
        perKmRate = 12.0;
        break;
    }

    final fare = baseFare + (distance * perKmRate);
    final time = (distance / 0.5).round(); // Assuming 30 km/h average

    setState(() {
      _estimatedFare = fare;
      _estimatedTime = time;
      _distance = distance;
      _isCalculating = false;
    });
  }

  double _calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    // Simplified distance calculation
    final dx = (lat2 - lat1) * 111; // 1 degree = ~111 km
    final dy = (lon2 - lon1) * 111;
    return (dx * dx + dy * dy).abs() * 1.5; // Rough estimate
  }

  void _requestRide() {
    if (widget.pickupLocation == null || widget.dropoffLocation == null) {
      return;
    }

    // Create a mock ride ID
    final rideId = 'ride_${DateTime.now().millisecondsSinceEpoch}';

    // Navigate to finding driver screen
    context.go(AppRouter.findingDriver, extra: {
      'rideId': rideId,
      'pickupLocation': widget.pickupLocation,
      'dropoffLocation': widget.dropoffLocation,
      'vehicleType': _selectedVehicleType,
      'paymentMethod': _selectedPaymentMethod,
      'estimatedFare': _estimatedFare,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Request Ride'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(AppRouter.home),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Locations Summary
            _buildLocationsSummary(),

            const SizedBox(height: 24),

            // Vehicle Type Selection
            Text(
              'Select Vehicle Type',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            _buildVehicleTypeSelector(),

            const SizedBox(height: 24),

            // Payment Method Selection
            Text(
              'Payment Method',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            _buildPaymentMethodSelector(),

            const SizedBox(height: 24),

            // Fare Estimate
            if (_isCalculating)
              const Center(child: CircularProgressIndicator())
            else if (_estimatedFare != null)
              _buildFareEstimate(),

            const SizedBox(height: 24),

            // Request Button
            ElevatedButton(
              onPressed: _requestRide,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_circle),
                  SizedBox(width: 8),
                  Text(
                    'Confirm Request',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationsSummary() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildLocationRow(
              icon: Icons.my_location,
              label: 'Pickup',
              address: widget.pickupLocation?.address ?? 'Unknown',
              color: Colors.green,
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  SizedBox(width: 20),
                  Expanded(child: Divider()),
                ],
              ),
            ),
            _buildLocationRow(
              icon: Icons.location_on,
              label: 'Drop-off',
              address: widget.dropoffLocation?.address ?? 'Unknown',
              color: Colors.red,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationRow({
    required IconData icon,
    required String label,
    required String address,
    required Color color,
  }) {
    return Row(
      children: [
        Icon(icon, color: color),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              Text(
                address,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVehicleTypeSelector() {
    return Column(
      children: [
        VehicleTypeCard(
          type: VehicleType.economy,
          isSelected: _selectedVehicleType == VehicleType.economy,
          onTap: () {
            setState(() => _selectedVehicleType = VehicleType.economy);
            _calculateFare();
          },
        ),
        const SizedBox(height: 8),
        VehicleTypeCard(
          type: VehicleType.comfort,
          isSelected: _selectedVehicleType == VehicleType.comfort,
          onTap: () {
            setState(() => _selectedVehicleType = VehicleType.comfort);
            _calculateFare();
          },
        ),
        const SizedBox(height: 8),
        VehicleTypeCard(
          type: VehicleType.premium,
          isSelected: _selectedVehicleType == VehicleType.premium,
          onTap: () {
            setState(() => _selectedVehicleType = VehicleType.premium);
            _calculateFare();
          },
        ),
      ],
    );
  }

  Widget _buildPaymentMethodSelector() {
    return Column(
      children: [
        PaymentMethodCard(
          method: PaymentMethod.cash,
          isSelected: _selectedPaymentMethod == PaymentMethod.cash,
          onTap: () {
            setState(() => _selectedPaymentMethod = PaymentMethod.cash);
          },
        ),
        const SizedBox(height: 8),
        PaymentMethodCard(
          method: PaymentMethod.card,
          isSelected: _selectedPaymentMethod == PaymentMethod.card,
          onTap: () {
            setState(() => _selectedPaymentMethod = PaymentMethod.card);
          },
        ),
        const SizedBox(height: 8),
        PaymentMethodCard(
          method: PaymentMethod.wallet,
          isSelected: _selectedPaymentMethod == PaymentMethod.wallet,
          onTap: () {
            setState(() => _selectedPaymentMethod = PaymentMethod.wallet);
          },
        ),
      ],
    );
  }

  Widget _buildFareEstimate() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.green[400]!, Colors.green[600]!],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Estimated Fare',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
              Text(
                'EGP ${_estimatedFare!.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildEstimateDetail(
                icon: Icons.straighten,
                label: 'Distance',
                value: '${_distance!.toStringAsFixed(1)} km',
              ),
              Container(width: 1, height: 40, color: Colors.white38),
              _buildEstimateDetail(
                icon: Icons.access_time,
                label: 'Time',
                value: '$_estimatedTime min',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEstimateDetail({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 24),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}