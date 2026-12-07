import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/project_item.dart';
import '../theme/app_theme.dart';

class ProjectCard extends StatelessWidget {
  const ProjectCard({required this.project, super.key});

  final ProjectItem project;

  Future<void> _openLive() async {
    if (project.liveUrl.isEmpty) {
      return;
    }
    final Uri uri = Uri.parse(project.liveUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Widget _cover(BuildContext context, bool wide) {
    if (project.image.isEmpty) {
      return Container(
        height: wide ? 200 : 170,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: <Color>[Color(0xFF0F766E), Color(0xFF134E4A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Text(
            project.title.isEmpty ? '?' : project.title[0],
            style: const TextStyle(
              color: Colors.white,
              fontSize: 56,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      );
    }
    return Image.asset(
      project.image,
      height: wide ? 200 : 170,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (BuildContext context, Object error, StackTrace? stack) {
        return Container(
          height: wide ? 200 : 170,
          color: AppTheme.surfaceLight,
          child: const Icon(Icons.image_not_supported, color: Colors.white54),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool wide = MediaQuery.of(context).size.width > 700;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Stack(
            children: <Widget>[
              _cover(context, wide),
              if (project.featured)
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.teal,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Featured',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  project.title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  project.description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: project.tech
                      .map(
                        (String tag) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.surfaceLight,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            tag,
                            style: const TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
                if (project.imageLabel.isNotEmpty) ...<Widget>[
                  const SizedBox(height: 10),
                  Text(
                    project.imageLabel,
                    style: const TextStyle(
                      color: AppTheme.textMuted,
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
                if (project.liveUrl.isNotEmpty) ...<Widget>[
                  const SizedBox(height: 14),
                  OutlinedButton.icon(
                    onPressed: _openLive,
                    icon: const Icon(Icons.open_in_new, size: 16),
                    label: const Text('View live'),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
