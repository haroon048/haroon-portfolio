import 'package:flutter/material.dart';

import '../models/stat_item.dart';
import 'animated_counter.dart';
import 'fade_in.dart';

class StatsSection extends StatelessWidget {
  const StatsSection({required this.stats, super.key});

  final List<StatItem> stats;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final int columns = width > 900 ? 4 : (width > 560 ? 2 : 1);
    return FadeIn(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              mainAxisExtent: 110,
            ),
            itemCount: stats.length,
            itemBuilder: (BuildContext context, int index) {
              final StatItem stat = stats[index];
              return AnimatedCounter(
                value: stat.value,
                label: stat.label,
                suffix: stat.suffix,
                decimals: stat.decimals,
              );
            },
          ),
        ),
      ),
    );
  }
}
