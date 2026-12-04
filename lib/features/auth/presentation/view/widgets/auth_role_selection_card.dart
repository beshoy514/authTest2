import 'package:clean_ops/core/constants/brand_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AuthRoleSelectionCard extends StatelessWidget {
  const AuthRoleSelectionCard({
    required this.title,
    required this.description,
    required this.iconAsset,
    required this.onTap,
    this.requiresApproval = false,
    this.iconBackground = const Color(0xFFE1EFE5),
    this.iconColor = const Color(0xFF267344),
    super.key,
  });

  final String title;
  final String description;
  final String iconAsset;
  final VoidCallback onTap;
  final bool requiresApproval;
  final Color iconBackground;
  final Color iconColor;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.white,
    elevation: 2,
    shadowColor: AppColors.authShadow,
    borderRadius: BorderRadius.circular(20),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        constraints: const BoxConstraints(minHeight: 126),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.navy, width: 1.7),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: iconBackground,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(17),
              child: SvgPicture.asset(
                iconAsset,
                colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.navy,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    description,
                    style: const TextStyle(
                      color: AppColors.authMuted,
                      fontSize: 13,
                      height: 1.2,
                    ),
                  ),
                  if (requiresApproval) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF3E5),
                        border: Border.all(color: AppColors.orange),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(
                            'assets/images/figma/icon_approval.svg',
                            width: 13,
                            height: 13,
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Requires Approval',
                            style: TextStyle(
                              color: Color(0xFFB65300),
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 8),
            SvgPicture.asset(
              'assets/images/figma/icon_chevron_right.svg',
              width: 18,
              height: 18,
            ),
          ],
        ),
      ),
    ),
  );
}
