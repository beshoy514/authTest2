import 'package:clean_ops/core/constants/brand_colors.dart';
import 'package:flutter/material.dart';

class CustomOnboardingButton extends StatelessWidget {
  const CustomOnboardingButton({
    required this.label,
    required this.onPressed,
    this.scale = 1,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 58 * scale,
      child: OutlinedButton(
        onPressed: onPressed,
        style:
            OutlinedButton.styleFrom(
              backgroundColor: AppColors.white,
              foregroundColor: AppColors.navy,
              side: BorderSide(color: AppColors.orange, width: 1.5 * scale),
              shape: const StadiumBorder(),
              shadowColor: AppColors.orange.withValues(alpha: 0.24),
              elevation: 5,
              padding: EdgeInsets.symmetric(horizontal: 24 * scale),
            ).copyWith(
              overlayColor: WidgetStatePropertyAll(
                AppColors.orange.withValues(alpha: 0.08),
              ),
            ),
        child: Text(
          label,
          style: TextStyle(fontSize: 15 * scale, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
