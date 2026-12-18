import 'package:flutter/material.dart';

import '../models/project_item.dart';
import 'reveal_on_scroll.dart';
import 'project_card.dart';
import 'section_title.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({required this.projects, super.key});
  final List<ProjectItem> projects;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        const Center(
          child: SectionTitle(
            kicker: 'Portfolio',
            title: 'My Portfolio',
            subtitle: 'Seven real Flutter products built with Firebase backends and clean Provider architecture.',
            centered: true,
          ),
        ),
        const SizedBox(height: 44),
        LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final int columns = constraints.maxWidth > 1020
                ? 3
                : constraints.maxWidth > 640
                ? 2
                : 1;
            const double spacing = 20;
            final double cardWidth =
                (constraints.maxWidth - spacing * (columns - 1)) / columns;
            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: <Widget>[
                for (int i = 0; i < projects.length; i++)
                  SizedBox(
                    width: cardWidth,
                    child: RevealOnScroll(
                      delay: Duration(milliseconds: (i % columns) * 130),
                      child: ProjectCard(project: projects[i]),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
