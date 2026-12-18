import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class AnimatedCounter extends StatelessWidget {
  const AnimatedCounter({
    required this.value,
    required this.label,
    this.suffix = '',
    this.decimals = 0,
    super.key,
  });

  final double value;
  final String label;
  final String suffix;
  final int decimals;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0, end: value),
          duration: const Duration(milliseconds: 1400),
          curve: Curves.easeOut,
          builder: (BuildContext context, double animated, Widget? child) {
            return Text(
              '${animated.toStringAsFixed(decimals)}$suffix',
              style: const TextStyle(
                color: AppTheme.accentLight,
                fontSize: 34,
                fontWeight: FontWeight.w800,
              ),
            );
          },
        ),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppTheme.textMuted, fontSize: 13),
        ),
      ],
    );
  }
}
