import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'reveal_on_scroll.dart';

class SkillBar extends StatelessWidget {
  const SkillBar({required this.name, required this.level, super.key});

  final String name;
  final int level;

  @override
  Widget build(BuildContext context) {
    return RevealOnScroll(
      builder: (BuildContext context, bool revealed) {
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
                TweenAnimationBuilder<int>(
                  tween: IntTween(begin: 0, end: revealed ? level : 0),
                  duration: const Duration(milliseconds: 1200),
                  curve: Curves.easeOutCubic,
                  builder: (BuildContext context, int value, Widget? child) {
                    return Text(
                      '$value%',
                      style: const TextStyle(color: AppTheme.accentLight),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: revealed ? level / 100 : 0),
                duration: const Duration(milliseconds: 1200),
                curve: Curves.easeOutCubic,
                builder:
                    (BuildContext context, double fraction, Widget? child) {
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
      },
    );
  }
}
