import 'dart:math' as math;

import 'package:clean_ops/features/splash/presentation/view/widgets/splash_background_layer.dart';
import 'package:clean_ops/features/splash/presentation/view/widgets/splash_loading_indicator.dart';
import 'package:clean_ops/features/splash/presentation/view/widgets/splash_brand_logo.dart';
import 'package:flutter/material.dart';

class SplashViewBody extends StatelessWidget {
  const SplashViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    final safeInsets = MediaQuery.viewPaddingOf(context);
    final safeHeight = math.max(
      screenSize.height - safeInsets.top - safeInsets.bottom,
      0,
    );
    final logoSize = math.min(screenSize.width * 0.46, safeHeight * 0.24);
    final loaderSize = math.min(screenSize.width * 0.067, safeHeight * 0.04);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const CustomSplashBackground(),
          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: safeHeight * 0.23),
                  child: CustomSplashLogo(size: logoSize),
                ),
                Padding(
                  padding: EdgeInsets.only(bottom: safeHeight * 0.034),
                  child: CustomSplashLoader(size: loaderSize),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
