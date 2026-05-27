import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:core/core.dart';
import '../../../../config/routes/app_router.dart';
import '../../../../core/mock/mock_data_manager.dart';

class FindingDriverScreen extends StatefulWidget {
  final Map<String, dynamic> rideData;

  const FindingDriverScreen({
    Key? key,
    required this.rideData,
  }) : super(key: key);

  @override
  State<FindingDriverScreen> createState() => _FindingDriverScreenState();
}

class _FindingDriverScreenState extends State<FindingDriverScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  int _searchingSeconds = 0;
  bool _driverFound = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _simulateFindingDriver();
  }

  Future<void> _simulateFindingDriver() async {
    // Simulate searching for driver
    for (int i = 0; i < 5; i++) {
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) {
        setState(() => _searchingSeconds++);
      }
    }

    // Driver found
    if (mounted) {
      setState(() => _driverFound = true);
      _animationController.stop();
    }

    // Wait a bit to show driver info
    await Future.delayed(const Duration(seconds: 2));

    // Navigate to trip tracking
    if (mounted) {
      final driver = MockDataManager().getRandomDriver();
      context.go(AppRouter.tripTracking, extra: {
        ...widget.rideData,
        'driver': driver,
      });
    }
  }

  void _cancelRide() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel Ride?'),
        content: const Text(
          'Are you sure you want to cancel this ride request?',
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
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_driverFound ? 'Driver Found!' : 'Finding Driver'),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Animation
              SizedBox(
                width: 250,
                height: 250,
                child: _driverFound
                    ? Lottie.asset(
                        'assets/animations/success.json',
                        repeat: false,
                      )
                    : Stack(
                        alignment: Alignment.center,
                        children: [
                          // Searching animation
                          RotationTransition(
                            turns: _animationController,
                            child: Container(
                              width: 200,
                              height: 200,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.green.withOpacity(0.3),
                                  width: 3,
                                ),
                              ),
                            ),
                          ),
                          // Car icon
                          const Icon(
                            Icons.local_taxi,
                            size: 80,
                            color: Colors.green,
                          ),
                        ],
                      ),
              ),

              const SizedBox(height: 32),

              // Status Text
              Text(
                _driverFound 
                    ? 'Driver Found!' 
                    : 'Finding a driver near you...',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 16),

              Text(
                _driverFound
                    ? 'Your driver is on the way'
                    : 'Please wait while we match you with the best driver',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.grey[600],
                    ),
                textAlign: TextAlign.center,
              ),

              if (!_driverFound) ...[
                const SizedBox(height: 32),

                // Progress Indicator
                const LinearProgressIndicator(),

                const SizedBox(height: 16),

                Text(
                  'Searching... $_searchingSeconds seconds',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],

              const Spacer(),

              // Trip Info Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue[200]!),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.lightbulb_outline,
                      color: Colors.blue,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Tip: Be ready at your pickup location for faster service',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.blue[900],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Trip Details Summary
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _buildDetailRow(
                        'Vehicle Type',
                        widget.rideData['vehicleType'].toString().split('.').last.toUpperCase(),
                        Icons.directions_car,
                      ),
                      const Divider(height: 20),
                      _buildDetailRow(
                        'Estimated Fare',
                        'EGP ${widget.rideData['estimatedFare']?.toStringAsFixed(2) ?? '0.00'}',
                        Icons.payments,
                      ),
                      const Divider(height: 20),
                      _buildDetailRow(
                        'Payment',
                        widget.rideData['paymentMethod'].toString().split('.').last.toUpperCase(),
                        Icons.payment,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Cancel Button
              if (!_driverFound)
                OutlinedButton(
                  onPressed: _cancelRide,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red, width: 2),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Cancel Request',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        const SizedBox(width: 12),
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}