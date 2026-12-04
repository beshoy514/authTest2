import 'dart:math' as math;

import 'package:clean_ops/core/constants/brand_colors.dart';
import 'package:clean_ops/features/onboarding/presentation/models/onboarding_slide_model.dart';
import 'package:clean_ops/features/onboarding/presentation/view/widgets/onboarding_floating_brand_logo.dart';
import 'package:clean_ops/features/onboarding/presentation/view/widgets/onboarding_primary_action_button.dart';
import 'package:clean_ops/features/onboarding/presentation/view/widgets/onboarding_page_header.dart';
import 'package:clean_ops/features/onboarding/presentation/view/widgets/onboarding_curved_hero_image.dart';
import 'package:clean_ops/features/onboarding/presentation/view/widgets/onboarding_step_indicator.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomOnboardingSlide extends StatelessWidget {
  const CustomOnboardingSlide({
    required this.slide,
    required this.pageIndex,
    required this.pageCount,
    required this.onBack,
    required this.onSkip,
    required this.onContinue,
    super.key,
  });

  final OnboardingSlide slide;
  final int pageIndex;
  final int pageCount;
  final VoidCallback onBack;
  final VoidCallback onSkip;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;
    final screenHeight = media.size.height;
    final screenWidth = media.size.width;
    final isLandscape = screenWidth > screenHeight;
    final scale = math
        .min(screenWidth / 390, screenHeight / 844)
        .clamp(0.72, 1.15)
        .toDouble();
    final heroHeight = math.min(
      470 * scale,
      screenHeight * (isLandscape ? 0.45 : 0.68),
    );
    final contentTopSpacing = 30 * scale;
    final titleDescriptionSpacing = 18 * scale;
    final indicatorButtonSpacing = 34 * scale;

    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: heroHeight,
          child: Stack(
            fit: StackFit.expand,
            children: [
              CustomOnboardingImage(
                imagePath: slide.imageAsset,
                fit: BoxFit.cover,
              ),
              CustomOnboardingBrandLogo(top: slide.logoTop, scale: scale),
              CustomOnboardingHeader(
                showBackButton: pageIndex > 0,
                onBack: onBack,
                onSkip: onSkip,
              ),
            ],
          ),
        ),
        Expanded(
          // Scrolls on short or landscape screens, fills the space otherwise.
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: 390,
                    minHeight: constraints.maxHeight,
                  ),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: EdgeInsetsDirectional.only(
                        top: contentTopSpacing,
                        bottom: bottomInset + 20 * scale,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                slide.title,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.plusJakartaSans(
                                  color: AppColors.navy,
                                  fontSize: 31 * scale,
                                  height: 40 / 31,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(
                                  top: titleDescriptionSpacing,
                                ),
                                child: Text(
                                  slide.description,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.plusJakartaSans(
                                    color: const Color(0xFF1F2937),
                                    fontSize: 15 * scale,
                                    height: 23 / 15,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              CustomOnboardingPageIndicator(
                                currentPage: pageIndex,
                                pageCount: pageCount,
                                scale: scale,
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                  26 * scale,
                                  indicatorButtonSpacing,
                                  26 * scale,
                                  0,
                                ),
                                child: CustomOnboardingButton(
                                  label: slide.actionLabel,
                                  onPressed: onContinue,
                                  scale: scale,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
