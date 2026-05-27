import 'package:flutter/material.dart';
import 'package:core/core.dart';

class VehicleTypeCard extends StatelessWidget {
  final VehicleType type;
  final bool isSelected;
  final VoidCallback onTap;

  const VehicleTypeCard({
    Key? key,
    required this.type,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  String _getVehicleName() {
    switch (type) {
      case VehicleType.economy:
        return 'Economy';
      case VehicleType.comfort:
        return 'Comfort';
      case VehicleType.premium:
        return 'Premium';
    }
  }

  String _getVehicleDescription() {
    switch (type) {
      case VehicleType.economy:
        return 'Affordable rides for everyday trips';
      case VehicleType.comfort:
        return 'More space and comfort for your journey';
      case VehicleType.premium:
        return 'Luxury cars for special occasions';
    }
  }

  IconData _getVehicleIcon() {
    switch (type) {
      case VehicleType.economy:
        return Icons.directions_car;
      case VehicleType.comfort:
        return Icons.airport_shuttle;
      case VehicleType.premium:
        return Icons.electric_car;
    }
  }

  String _getCapacity() {
    switch (type) {
      case VehicleType.economy:
        return '4 seats';
      case VehicleType.comfort:
        return '6 seats';
      case VehicleType.premium:
        return '4 seats';
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppBorderRadius.lg),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withOpacity(0.1)
              : Colors.transparent,
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.greyLight,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(AppBorderRadius.lg),
        ),
        child: Row(
          children: [
            // Vehicle Icon
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary
                    : AppColors.greyLight,
                borderRadius: BorderRadius.circular(AppBorderRadius.md),
              ),
              child: Icon(
                _getVehicleIcon(),
                color: isSelected ? AppColors.white : AppColors.grey,
                size: 32,
              ),
            ),

            const SizedBox(width: AppSpacing.md),

            // Vehicle Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _getVehicleName(),
                    style: AppTextStyles.h3.copyWith(
                      color: isSelected ? AppColors.primary : null,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _getVehicleDescription(),
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.grey,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.person,
                        size: 16,
                        color: AppColors.grey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _getCapacity(),
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Selection Indicator
            if (isSelected)
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  color: AppColors.white,
                  size: 20,
                ),
              ),
          ],
        ),
      ),
    );
  }
}