import 'dart:math' as math;

import 'package:clean_ops/features/splash/presentation/view/widgets/splash_background_layer.dart';
import 'package:clean_ops/features/splash/presentation/view/widgets/splash_brand_logo.dart';
import 'package:flutter/material.dart';

class SplashViewBody extends StatelessWidget {
  const SplashViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    final safeInsets = MediaQuery.viewPaddingOf(context);
    final safeHeight = screenSize.height - safeInsets.top - safeInsets.bottom;
    final scale = math
        .min(screenSize.width / 390, safeHeight / 844)
        .clamp(0.72, 1.15)
        .toDouble();

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const CustomSplashBackground(),
          SafeArea(
            child: CustomSplashLogo(scale: scale, safeTopInset: safeInsets.top),
          ),
        ],
      ),
    );
  }
}
