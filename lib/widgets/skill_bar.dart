import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class SkillBar extends StatelessWidget {
  const SkillBar({required this.name, required this.level, super.key});

  final String name;
  final int level;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Expanded(
              child: Text(
                name,
                style: const TextStyle(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Text(
              '$level%',
              style: const TextStyle(color: AppTheme.accentLight),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: level / 100),
            duration: const Duration(milliseconds: 1100),
            curve: Curves.easeOut,
            builder: (BuildContext context, double fraction, Widget? child) {
              return LinearProgressIndicator(
                value: fraction,
                minHeight: 8,
                backgroundColor: AppTheme.surfaceLight,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  AppTheme.accent,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
