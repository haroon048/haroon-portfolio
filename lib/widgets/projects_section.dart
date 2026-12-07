import 'package:flutter/material.dart';

import '../models/project_item.dart';
import 'fade_in.dart';
import 'project_card.dart';
import 'section_title.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({required this.projects, super.key});

  final List<ProjectItem> projects;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double maxWidth = constraints.maxWidth;
        final int columns = maxWidth > 1000 ? 3 : (maxWidth > 640 ? 2 : 1);
        const double spacing = 16;
        final double cardWidth =
            (maxWidth - spacing * (columns - 1)) / columns;
        return FadeIn(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SectionTitle(
                kicker: 'Projects',
                title: 'Shipped work',
                subtitle:
                    'Real apps and products — tap a live link where one is available.',
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: projects
                    .map(
                      (ProjectItem project) => SizedBox(
                        width: cardWidth,
                        child: ProjectCard(project: project),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        );
      },
    );
  }
}
