import 'package:clean_ops/core/constants/brand_colors.dart';
import 'package:flutter/material.dart';

class AuthTermsAgreement extends StatelessWidget {
  const AuthTermsAgreement({required this.value, required this.onChanged, super.key});

  final bool value;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 23,
          height: 23,
          child: Checkbox(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.orange,
            side: BorderSide.none,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text.rich(
              TextSpan(
                style: const TextStyle(color: AppColors.authMuted, fontSize: 10.5, height: 1.35),
                children: const [
                  TextSpan(text: 'I agree to the '),
                  TextSpan(text: 'Terms of Service', style: TextStyle(color: AppColors.orange, fontWeight: FontWeight.w600, decoration: TextDecoration.underline)),
                  TextSpan(text: '\nand '),
                  TextSpan(text: 'Privacy Policy', style: TextStyle(color: AppColors.orange, fontWeight: FontWeight.w600, decoration: TextDecoration.underline)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
