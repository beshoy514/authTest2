import 'package:flutter/material.dart';

class CustomSplashLogo extends StatelessWidget {
  const CustomSplashLogo({this.size = 180, super.key});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/brand/logo_full.png',
      width: size,
      height: size * (190 / 180),
      fit: BoxFit.contain,
    );
  }
}
