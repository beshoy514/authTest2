import 'package:clean_ops/core/constants/brand_colors.dart';
import 'package:clean_ops/features/auth/presentation/view_model/auth_flow_state.dart';
import 'package:flutter/material.dart';

class AuthAccountTypeCard extends StatelessWidget {
  const AuthAccountTypeCard({
    required this.type,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final SignupAccountType type;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = selected;
    final title = type == SignupAccountType.citizen ? 'Citizen' : 'Cleaning Team';
    final detail = type == SignupAccountType.citizen
        ? 'Report issues &\ntrack progress'
        : 'Receive tasks &\nmanage work';
    final icon = type == SignupAccountType.citizen
        ? Icons.person_outline
        : Icons.groups_outlined;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          height: 94,
          padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 5),
          decoration: BoxDecoration(
            color: enabled ? AppColors.white : const Color(0xFFE1E3E6),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: enabled ? AppColors.orange : const Color(0xFFD5D8DC),
              width: enabled ? 1.5 : 1,
            ),
            boxShadow: enabled
                ? const [BoxShadow(color: AppColors.authShadow, blurRadius: 8, offset: Offset(0, 2))]
                : null,
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 20, color: enabled ? AppColors.orange : const Color(0xFFB9BEC5)),
                  Text(title, textAlign: TextAlign.center, style: TextStyle(
                    color: enabled ? AppColors.navy : const Color(0xFF8D949D),
                    fontSize: 11, fontWeight: FontWeight.w700,
                  )),
                  Text(detail, textAlign: TextAlign.center, style: TextStyle(
                    color: enabled ? AppColors.authMuted : const Color(0xFFA5ABB3),
                    fontSize: 8, height: 1.15,
                  )),
                ],
              ),
              Positioned(
                top: 1,
                right: 1,
                child: Icon(
                  enabled ? Icons.check_circle : Icons.circle,
                  color: enabled ? AppColors.orange : const Color(0xFFBFC3C9),
                  size: 17,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
