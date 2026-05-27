import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../config/theme/app_theme.dart';

class LoadingWidget extends StatelessWidget {
  final String? message;
  final bool showAnimation;

  const LoadingWidget({
    Key? key,
    this.message,
    this.showAnimation = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (showAnimation)
            SizedBox(
              width: 150,
              height: 150,
              child: Lottie.asset(
                'assets/animations/loading.json',
                fit: BoxFit.contain,
              ),
            )
          else
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          if (message != null) ...[
            const SizedBox(height: AppSpacing.lg),
            Text(
              message!,
              style: AppTextStyles.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}