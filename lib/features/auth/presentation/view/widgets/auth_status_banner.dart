import 'package:clean_ops/core/constants/brand_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum LoginNotice { pending, rejected }

class AuthStatusBanner extends StatelessWidget {
  const AuthStatusBanner({required this.notice, this.onTap, super.key});

  final LoginNotice notice;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final pending = notice == LoginNotice.pending;
    final background = pending
        ? const Color(0xFFFFF4DF)
        : const Color(0xFFFDEBEC);
    final border = pending ? const Color(0xFFFFB547) : const Color(0xFFFF6262);
    final titleColor = pending
        ? const Color(0xFF8A5500)
        : const Color(0xFF9A2222);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: border),
          ),
          child: Row(
            children: [
              _StatusIcon(pending: pending),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pending
                          ? 'Account Pending Approval'
                          : 'Application Rejected',
                      style: TextStyle(
                        color: titleColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      pending
                          ? 'Your application is still under review. You can sign in once it is approved.'
                          : 'Reason: Service area not covered by CleanOps. Contact support or apply again.',
                      style: const TextStyle(
                        color: AppColors.navy,
                        fontSize: 11,
                        height: 1.28,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusIcon extends StatelessWidget {
  const _StatusIcon({required this.pending});

  final bool pending;

  @override
  Widget build(BuildContext context) => Container(
    width: 32,
    height: 32,
    decoration: BoxDecoration(
      color: pending ? const Color(0xFFFFE2AC) : const Color(0xFFFFCACA),
      shape: BoxShape.circle,
    ),
    child: pending
        ? const Icon(
            Icons.access_time_rounded,
            color: Color(0xFFB77817),
            size: 19,
          )
        : Padding(
            padding: const EdgeInsets.all(9),
            child: SvgPicture.asset('assets/images/figma/icon_x.svg'),
          ),
  );
}
