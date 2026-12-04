import 'dart:math' as math;

import 'package:clean_ops/core/constants/brand_colors.dart';
import 'package:clean_ops/features/auth/presentation/view/widgets/auth_back_button.dart';
import 'package:flutter/material.dart';

class RecoveryScreenShell extends StatelessWidget {
  const RecoveryScreenShell({
    required this.child,
    required this.onBack,
    this.bottom,
    super.key,
  });

  final Widget child;
  final VoidCallback onBack;
  final Widget? bottom;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.white, AppColors.authCanvas],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: math.max(width * .062, (width - 480) / 2),
              vertical: 8,
            ),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: AuthBackButton(onPressed: onBack),
                ),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) => SingleChildScrollView(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight,
                        ),
                        child: IntrinsicHeight(child: child),
                      ),
                    ),
                  ),
                ),
                if (bottom != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8, bottom: 18),
                    child: bottom!,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
