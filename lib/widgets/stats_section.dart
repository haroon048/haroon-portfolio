import 'package:flutter/material.dart';

import '../models/stat_item.dart';
import '../theme/app_theme.dart';
import 'animated_counter.dart';
import 'fade_in.dart';

class StatsSection extends StatelessWidget {
  const StatsSection({required this.stats, super.key});
  final List<StatItem> stats;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final int columns = width > 760 ? stats.length.clamp(1, 4) : 1;
    return FadeIn(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: AppTheme.border),
        ),
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisExtent: 128,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
          ),
          itemCount: stats.length,
          itemBuilder: (BuildContext context, int index) {
            final StatItem stat = stats[index];
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                AnimatedCounter(
                  value: stat.value,
                  label: stat.label,
                  suffix: stat.suffix,
                  decimals: stat.decimals,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
