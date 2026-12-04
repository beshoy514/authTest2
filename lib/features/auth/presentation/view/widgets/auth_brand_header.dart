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
        width: (width * 0.56).clamp(190, 220).toDouble(),
        height: 78,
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
    this.titleFontSize,
    this.titleLineHeight,
    this.subtitleSpacing,
    this.subtitleFontSize,
    this.subtitleLineHeight,
    super.key,
  });

  final String title;
  final String subtitle;
  final bool compact;
  final double? titleFontSize;
  final double? titleLineHeight;
  final double? subtitleSpacing;
  final double? subtitleFontSize;
  final double? subtitleLineHeight;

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
            fontSize:
                titleFontSize ??
                (width * (compact ? 0.067 : 0.072))
                    .clamp(21, compact ? 26 : 29)
                    .toDouble(),
            fontWeight: FontWeight.w700,
            height: titleLineHeight ?? (compact ? 1.35 : 1.14),
          ),
        ),
        SizedBox(height: subtitleSpacing ?? (compact ? 7 : 12)),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.authMuted,
            fontSize:
                subtitleFontSize ?? (width * 0.036).clamp(13, 14).toDouble(),
            height: subtitleLineHeight ?? 1.5,
          ),
        ),
      ],
    );
  }
}
