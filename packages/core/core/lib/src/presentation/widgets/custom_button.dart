import 'package:flutter/material.dart';
import '../../config/theme/app_theme.dart';

enum ButtonType { primary, secondary, outlined, text }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonType type;
  final bool isLoading;
  final IconData? icon;
  final double? width;
  final double? height;

  const CustomButton({
    Key? key,
    required this.text,
    this.onPressed,
    this.type = ButtonType.primary,
    this.isLoading = false,
    this.icon,
    this.width,
    this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return SizedBox(
        width: width ?? double.infinity,
        height: height ?? 50,
        child: ElevatedButton(
          onPressed: null,
          child: const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
            ),
          ),
        ),
      );
    }

    switch (type) {
      case ButtonType.primary:
        return SizedBox(
          width: width ?? double.infinity,
          height: height ?? 50,
          child: ElevatedButton(
            onPressed: onPressed,
            child: _buildButtonContent(),
          ),
        );

      case ButtonType.secondary:
        return SizedBox(
          width: width ?? double.infinity,
          height: height ?? 50,
          child: ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accent,
            ),
            child: _buildButtonContent(),
          ),
        );

      case ButtonType.outlined:
        return SizedBox(
          width: width ?? double.infinity,
          height: height ?? 50,
          child: OutlinedButton(
            onPressed: onPressed,
            child: _buildButtonContent(),
          ),
        );

      case ButtonType.text:
        return TextButton(
          onPressed: onPressed,
          child: _buildButtonContent(),
        );
    }
  }

  Widget _buildButtonContent() {
    if (icon != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon),
          const SizedBox(width: AppSpacing.sm),
          Text(text),
        ],
      );
    }
    return Text(text);
  }
}