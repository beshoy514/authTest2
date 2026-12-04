import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AuthRecoveryStatusIcon extends StatelessWidget {
  const AuthRecoveryStatusIcon({
    required this.assetPath,
    required this.backgroundColor,
    required this.borderColor,
    this.size = 96,
    this.iconPadding = 26,
    super.key,
  });

  final String assetPath;
  final Color backgroundColor;
  final Color borderColor;
  final double size;
  final double iconPadding;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    padding: EdgeInsets.all(iconPadding),
    decoration: BoxDecoration(
      color: backgroundColor,
      shape: BoxShape.circle,
      border: Border.all(color: borderColor, width: 2),
    ),
    child: SvgPicture.asset(assetPath),
  );
}
