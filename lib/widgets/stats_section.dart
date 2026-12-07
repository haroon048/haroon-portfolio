import 'package:flutter/material.dart';

import '../models/stat_item.dart';
import '../theme/app_theme.dart';
import 'animated_counter.dart';
import 'fade_in.dart';

class StatsSection extends StatelessWidget {
  const StatsSection({required this.stats, super.key});
  final List<StatItem> stats;

  IconData _icon(int index) {
    return switch (index) {
      0 => Icons.apps_outlined,
      1 => Icons.eco_outlined,
      2 => Icons.shopping_bag_outlined,
      _ => Icons.psychology_outlined,
    };
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final int desktopColumns = stats.isEmpty
        ? 1
        : (stats.length >= 4 ? 4 : stats.length);
    final int columns = width > 900 ? desktopColumns : (width > 560 ? 2 : 1);
    return FadeIn(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          gradient: AppTheme.panelGradient,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: AppTheme.border),
        ),
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisExtent: 176,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: stats.length,
          itemBuilder: (BuildContext context, int index) {
            final StatItem stat = stats[index];
            return Container(
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF0B1730),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.border),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Icon(_icon(index), color: AppTheme.tealLight, size: 22),
                  const SizedBox(height: 8),
                  AnimatedCounter(
                    value: stat.value,
                    label: stat.label,
                    suffix: stat.suffix,
                    decimals: stat.decimals,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
