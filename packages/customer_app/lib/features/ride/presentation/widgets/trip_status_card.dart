import 'package:flutter/material.dart';
import 'package:core/core.dart';

class TripStatusCard extends StatelessWidget {
  final RideStatus status;
  final String message;
  final IconData icon;

  const TripStatusCard({
    Key? key,
    required this.status,
    required this.message,
    required this.icon,
  }) : super(key: key);

  Color _getStatusColor() {
    switch (status) {
      case RideStatus.requested:
        return AppColors.warning;
      case RideStatus.accepted:
        return AppColors.info;
      case RideStatus.driverArrived:
        return AppColors.success;
      case RideStatus.started:
        return AppColors.primary;
      case RideStatus.completed:
        return AppColors.success;
      case RideStatus.cancelled:
        return AppColors.error;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppBorderRadius.lg),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: _getStatusColor().withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppBorderRadius.md),
            ),
            child: Icon(
              icon,
              color: _getStatusColor(),
              size: 28,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message,
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Stay tuned for updates',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.grey,
                  ),
                ),
              ],
            ),
          ),
          // Progress Indicator
          SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(_getStatusColor()),
            ),
          ),
        ],
      ),
    );
  }
}