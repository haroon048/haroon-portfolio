import 'package:flutter/material.dart';

import '../models/skill_item.dart';
import 'fade_in.dart';
import 'section_title.dart';
import 'skill_bar.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({required this.skills, super.key});

  final List<SkillItem> skills;

  Widget _categoryCard(BuildContext context, String category) {
    final List<SkillItem> items = skills
        .where((SkillItem s) => s.category == category)
        .toList();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(category, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            ...items.map(
              (SkillItem item) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: SkillBar(name: item.name, level: item.level),
              ),
            ),
          ],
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
    final double width = MediaQuery.of(context).size.width;
    final bool wide = width > 900;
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
    final Widget columns = wide
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: Column(
                  children: left
                      .map(
                        (Widget w) => Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: w,
                        ),
                      )
                      .toList(),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  children: right
                      .map(
                        (Widget w) => Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: w,
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          )
        : Column(
            children: left
                .map(
                  (Widget w) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: w,
                  ),
                )
                .toList(),
          );
    return FadeIn(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const SectionTitle(
            kicker: 'Skills',
            title: 'What I work with',
            subtitle: 'Flutter first — with the Firebase, Python and ML pieces that turn an app into a finished product.',
          ),
          const SizedBox(height: 24),
          columns,
        ],
      ),
    );
  }
}
