import 'package:clean_ops/core/constants/brand_colors.dart';
import 'package:flutter/material.dart';

class AuthPrimaryButton extends StatelessWidget {
  const AuthPrimaryButton({
    required this.label,
    required this.onPressed,
    this.fontWeight = FontWeight.w600,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;
  final FontWeight fontWeight;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.white,
          foregroundColor: AppColors.navy,
          side: const BorderSide(color: AppColors.orange, width: 2),
          shape: const StadiumBorder(),
          elevation: 4,
          shadowColor: AppColors.orange.withValues(alpha: .25),
          textStyle: TextStyle(fontSize: 18, fontWeight: fontWeight),
        ),
        child: Text(label),
      ),
    );
  }
}
