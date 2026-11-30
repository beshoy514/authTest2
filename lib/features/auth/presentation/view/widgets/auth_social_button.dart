import 'package:clean_ops/core/constants/brand_colors.dart';
import 'package:flutter/material.dart';

class AuthSocialButton extends StatelessWidget {
  const AuthSocialButton({required this.provider, required this.onPressed, super.key});

  final String provider;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final isGoogle = provider == 'Google';
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.white,
          foregroundColor: AppColors.navy,
          side: const BorderSide(color: Color(0xFFE7EBF1)),
          shape: const StadiumBorder(),
          elevation: 3,
          shadowColor: AppColors.authShadow,
          textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isGoogle)
              const Text('G', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF4285F4)))
            else
              const _MicrosoftMark(),
            const SizedBox(width: 9),
            Text('Continue with $provider'),
          ],
        ),
      ),
    );
  }
}

class _MicrosoftMark extends StatelessWidget {
  const _MicrosoftMark();

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 16,
    height: 16,
    child: Wrap(spacing: 2, runSpacing: 2, children: const [
      _MicrosoftTile(color: Color(0xFFF25022)),
      _MicrosoftTile(color: Color(0xFF7FBA00)),
      _MicrosoftTile(color: Color(0xFF00A4EF)),
      _MicrosoftTile(color: Color(0xFFFFB900)),
    ]),
  );
}

class _MicrosoftTile extends StatelessWidget {
  const _MicrosoftTile({required this.color});
  final Color color;
  @override
  Widget build(BuildContext context) => Container(width: 7, height: 7, color: color);
}
