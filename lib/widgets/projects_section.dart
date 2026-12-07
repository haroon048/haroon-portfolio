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
        final int columns = maxWidth > 860 ? 2 : 1;
        const double spacing = 20;
        final double cardWidth = (maxWidth - spacing * (columns - 1)) / columns;
        final List<ProjectItem> rest = projects.length > 1
            ? projects.sublist(1)
            : <ProjectItem>[];
        return FadeIn(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SectionTitle(
                kicker: 'Projects',
                title: 'Featured work',
                subtitle: 'Seven real Flutter products — AI, e-commerce, field operations, personal finance, food and booking, built with Firebase backends and clean Provider architecture.',
              ),
              const SizedBox(height: 28),
              if (projects.isNotEmpty)
                ProjectCard(project: projects.first, large: true),
              if (rest.isNotEmpty) ...<Widget>[
                const SizedBox(height: 20),
                Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: rest
                      .map(
                        (ProjectItem project) => SizedBox(
                          width: cardWidth,
                          child: ProjectCard(project: project),
                        ),
                      )
                      .toList(),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
