import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:core/core.dart';
import '../../../../config/routes/app_router.dart';

class RateRideScreen extends StatefulWidget {
  final String rideId;

  const RateRideScreen({
    Key? key,
    required this.rideId,
  }) : super(key: key);

  @override
  State<RateRideScreen> createState() => _RateRideScreenState();
}

class _RateRideScreenState extends State<RateRideScreen> {
  double _rating = 0;
  final TextEditingController _feedbackController = TextEditingController();
  final List<String> _quickFeedback = [
    'Great Service',
    'Clean Car',
    'Safe Driving',
    'Friendly',
    'On Time',
    'Professional',
  ];
  final Set<String> _selectedFeedback = {};

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  void _submitRating() {
    if (_rating == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a rating'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    // TODO: Submit rating to backend
    // context.read<RideBloc>().add(RateRideEvent(...));

    // Show success message
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 150,
              height: 150,
              child: Lottie.asset(
                AssetConstants.success,
                repeat: false,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Thank You!',
              style: AppTextStyles.h2,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Your feedback helps us improve',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.grey,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          CustomButton(
            text: 'Done',
            onPressed: () {
              context.go(AppRouter.home);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rate Your Trip'),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Success Animation
              SizedBox(
                height: 200,
                child: Lottie.asset(
                  AssetConstants.success,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: AppSpacing.lg),

              // Title
              Text(
                'Trip Completed!',
                style: AppTextStyles.h2,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: AppSpacing.sm),

              Text(
                'How was your ride?',
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.grey,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: AppSpacing.xxl),

              // Driver Info Card
              _buildDriverInfoCard(),

              const SizedBox(height: AppSpacing.xl),

              // Rating Stars
              Text(
                'Rate your driver',
                style: AppTextStyles.h3,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: AppSpacing.md),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return IconButton(
                    onPressed: () {
                      setState(() => _rating = (index + 1).toDouble());
                    },
                    icon: Icon(
                      index < _rating ? Icons.star : Icons.star_border,
                      size: 40,
                      color: AppColors.warning,
                    ),
                  );
                }),
              ),

              if (_rating > 0) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  _getRatingText(),
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],

              const SizedBox(height: AppSpacing.xl),

              // Quick Feedback Tags
              Text(
                'Quick Feedback',
                style: AppTextStyles.h3,
              ),

              const SizedBox(height: AppSpacing.md),

              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: _quickFeedback.map((feedback) {
                  final isSelected = _selectedFeedback.contains(feedback);
                  return FilterChip(
                    label: Text(feedback),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _selectedFeedback.add(feedback);
                        } else {
                          _selectedFeedback.remove(feedback);
                        }
                      });
                    },
                    selectedColor: AppColors.primary.withOpacity(0.2),
                    checkmarkColor: AppColors.primary,
                  );
                }).toList(),
              ),

              const SizedBox(height: AppSpacing.xl),

              // Additional Feedback
              Text(
                'Additional Feedback (Optional)',
                style: AppTextStyles.h3,
              ),

              const SizedBox(height: AppSpacing.md),

              TextField(
                controller: _feedbackController,
                maxLines: 4,
                maxLength: 200,
                decoration: const InputDecoration(
                  hintText: 'Share more details about your experience...',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              // Submit Button
              CustomButton(
                text: 'Submit Rating',
                onPressed: _submitRating,
                icon: Icons.send,
              ),

              const SizedBox(height: AppSpacing.md),

              // Skip Button
              TextButton(
                onPressed: () => context.go(AppRouter.home),
                child: const Text('Skip for now'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDriverInfoCard() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.greyLight.withOpacity(0.3),
        borderRadius: BorderRadius.circular(AppBorderRadius.lg),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: AppColors.primary,
            child: Text(
              'A',
              style: AppTextStyles.h2.copyWith(color: AppColors.white),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ahmed Mohamed',
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.star,
                      size: 16,
                      color: AppColors.warning,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '4.8',
                      style: AppTextStyles.bodySmall,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      '• Toyota Corolla',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getRatingText() {
    if (_rating >= 5) return 'Excellent!';
    if (_rating >= 4) return 'Good';
    if (_rating >= 3) return 'Average';
    if (_rating >= 2) return 'Below Average';
    return 'Poor';
  }
}