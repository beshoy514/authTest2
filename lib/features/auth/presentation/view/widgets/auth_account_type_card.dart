import 'package:clean_ops/core/constants/brand_colors.dart';
import 'package:clean_ops/features/auth/presentation/view_model/auth_flow_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AuthAccountTypeCard extends StatelessWidget {
  const AuthAccountTypeCard({
    required this.type,
    required this.selected,
    required this.onTap,
    this.expand = true,
    super.key,
  });

  final SignupAccountType type;
  final bool selected;
  final VoidCallback onTap;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final enabled = selected;
    final (title, detail, iconAsset) = switch (type) {
      SignupAccountType.citizen => (
        'Citizen',
        'Report issues &\ntrack progress',
        'chip_citizen.svg',
      ),
      SignupAccountType.operatorCompany => (
        'Operator /\nCleaning Team',
        'Manage dispatch\n& teams',
        'chip_company.svg',
      ),
      SignupAccountType.fieldTeamMember => (
        'Field Team\nMember',
        'Join an approved\ncompany',
        'chip_field_team.svg',
      ),
    };

    final card = InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        constraints: const BoxConstraints(minHeight: 94),
        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
        decoration: BoxDecoration(
          color: enabled ? AppColors.white : const Color(0xFFD9DADD),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: enabled ? AppColors.orange : const Color(0xFFD5D8DC),
            width: enabled ? 2 : 1,
          ),
          boxShadow: enabled
              ? const [
                  BoxShadow(
                    color: AppColors.authShadow,
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  'assets/images/figma/$iconAsset',
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    enabled ? AppColors.orange : const Color(0xFFA3A6AD),
                    BlendMode.srcIn,
                  ),
                ),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: enabled ? AppColors.navy : const Color(0xFF8D949D),
                    fontSize: type == SignupAccountType.citizen ? 13 : 12,
                    fontWeight: FontWeight.w700,
                    height: 1.05,
                  ),
                ),
                Text(
                  detail,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: enabled
                        ? AppColors.authMuted
                        : const Color(0xFFA5ABB3),
                    fontSize: type == SignupAccountType.citizen ? 10 : 9.5,
                    height: type == SignupAccountType.citizen ? 1.2 : 1.26,
                  ),
                ),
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
    );
    return expand ? Expanded(child: card) : SizedBox(width: 106, child: card);
  }
}
