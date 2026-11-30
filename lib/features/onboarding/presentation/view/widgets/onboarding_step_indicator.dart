import 'package:clean_ops/core/constants/brand_colors.dart';
import 'package:flutter/material.dart';

class CustomOnboardingPageIndicator extends StatelessWidget {
  const CustomOnboardingPageIndicator({
    required this.currentPage,
    required this.pageCount,
    this.scale = 1,
    super.key,
  });

  final int currentPage;
  final int pageCount;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(pageCount, (index) {
        final isSelected = index == currentPage;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: EdgeInsets.symmetric(horizontal: 4 * scale),
          width: (isSelected ? 15 : 6) * scale,
          height: 6 * scale,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.orange : const Color(0xFFD5DCE5),
            borderRadius: BorderRadius.circular(20 * scale),
          ),
        );
      }),
    );
  }
}
