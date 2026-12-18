import 'package:flutter/material.dart';

import '../models/skill_item.dart';
import '../theme/app_theme.dart';
import 'hover_lift.dart';
import 'reveal_on_scroll.dart';
import 'section_title.dart';
import 'skill_bar.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({required this.skills, super.key});
  final List<SkillItem> skills;

  IconData _icon(String category) {
    return switch (category) {
      'Mobile Development' => Icons.phone_iphone_outlined,
      'Backend & Cloud' => Icons.cloud_outlined,
      'AI & ML' => Icons.psychology_outlined,
      _ => Icons.build_outlined,
    };
  }

  Widget _categoryCard(BuildContext context, String category) {
    final List<SkillItem> items = skills
        .where((SkillItem s) => s.category == category)
        .toList();
    return RevealOnScroll(
      child: HoverLift(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: AppTheme.panelGradient,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: AppTheme.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1D1030),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: const Color(0xFF3B1D5E)),
                    ),
                    child: Icon(
                      _icon(category),
                      color: AppTheme.accentLight,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      category,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ...items.map(
                (SkillItem item) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: SkillBar(name: item.name, level: item.level),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<String> categories = skills
        .map((SkillItem s) => s.category)
        .toSet()
        .toList();
    final bool wide = MediaQuery.of(context).size.width > 900;
    final List<Widget> left = <Widget>[];
    final List<Widget> right = <Widget>[];
    for (int i = 0; i < categories.length; i++) {
      final Widget card = _categoryCard(context, categories[i]);
      if (wide && i.isOdd) {
        right.add(card);
      } else {
        left.add(card);
      }
    }
    List<Widget> spaced(List<Widget> cards) {
      return cards
          .map(
            (Widget w) =>
                Padding(padding: const EdgeInsets.only(bottom: 18), child: w),
          )
          .toList();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const SectionTitle(
          kicker: 'Skills',
          title: 'My Skills',
          subtitle: 'Flutter first — with the Firebase, Python and ML pieces that turn an app into a finished product.',
        ),
        const SizedBox(height: 28),
        if (wide)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(child: Column(children: spaced(left))),
              const SizedBox(width: 18),
              Expanded(child: Column(children: spaced(right))),
            ],
          )
        else
          Column(children: spaced(left)),
      ],
    );
  }
}
