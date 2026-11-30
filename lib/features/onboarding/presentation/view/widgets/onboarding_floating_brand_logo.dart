import 'package:flutter/material.dart';

class CustomOnboardingBrandLogo extends StatelessWidget {
  const CustomOnboardingBrandLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.viewPaddingOf(context).top;
    final logoWidth = (MediaQuery.sizeOf(context).width * (150 / 390))
        .clamp(96.0, 150.0)
        .toDouble();

    return Positioned(
      top: topInset + logoWidth * (48 / 150),
      left: 0,
      right: 0,
      child: Center(
        child: Image.asset(
          'assets/images/brand/logo_horizontal.png',
          width: logoWidth,
          height: logoWidth * (42 / 150),
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
