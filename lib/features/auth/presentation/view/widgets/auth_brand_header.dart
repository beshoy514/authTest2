import 'package:clean_ops/core/constants/brand_colors.dart';
import 'package:flutter/material.dart';

class AuthBrandHeader extends StatelessWidget {
  const AuthBrandHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Center(
      child: Image.asset(
        'assets/images/brand/logo_horizontal.png',
        width: width * 0.52,
        height: 74,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => Text(
          'CleanOps',
          style: TextStyle(
            fontSize: width * 0.09,
            fontWeight: FontWeight.w800,
            color: AppColors.navy,
          ),
        ),
      ),
    );
  }
}

class AuthPageHeading extends StatelessWidget {
  const AuthPageHeading({
    required this.title,
    required this.subtitle,
    this.compact = false,
    super.key,
  });

  final String title;
  final String subtitle;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.navy,
            fontSize: (width * (compact ? 0.052 : 0.058)).clamp(20, 25).toDouble(),
            fontWeight: FontWeight.w700,
            height: 1.16,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.authMuted,
            fontSize: (width * 0.034).clamp(12, 14).toDouble(),
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
