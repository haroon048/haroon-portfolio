import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/project_item.dart';
import '../theme/app_theme.dart';

class ProjectCard extends StatefulWidget {
  const ProjectCard({required this.project, this.large = false, super.key});
  final ProjectItem project;
  final bool large;

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hovered = false;

  Future<void> _openLive() async {
    final Uri uri = Uri.parse(widget.project.liveUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, webOnlyWindowName: '_blank');
    }
  }

  IconData get _icon {
    final String category = widget.project.category.toLowerCase();
    if (category.contains('food')) {
      return Icons.restaurant_outlined;
    }
    if (category.contains('nanny') || category.contains('booking')) {
      return Icons.child_care_outlined;
    }
    if (category.contains('finance')) {
      return Icons.account_balance_wallet_outlined;
    }
    if (category.contains('field')) {
      return Icons.assignment_turned_in_outlined;
    }
    if (category.contains('commerce')) {
      return Icons.shopping_bag_outlined;
    }
    return Icons.eco_outlined;
  }

  Widget _cover() {
    final ProjectItem project = widget.project;
    if (project.image.isEmpty) {
      return AnimatedContainer(
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
        height: 230,
        color: _hovered ? const Color(0xFF24103D) : const Color(0xFF161616),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              AnimatedScale(
                scale: _hovered ? 1.22 : 1,
                duration: const Duration(milliseconds: 320),
                curve: Curves.easeOutBack,
                child: Icon(_icon, color: AppTheme.accentLight, size: 56),
              ),
              const SizedBox(height: 16),
              Text(
                project.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      );
    }
    return SizedBox(
      height: 230,
      child: ClipRect(
        child: AnimatedScale(
          scale: _hovered ? 1.09 : 1,
          duration: const Duration(milliseconds: 380),
          curve: Curves.easeOutCubic,
          child: Row(
            children: <Widget>[
              Expanded(
                child: Image.asset(
                  project.image,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                ),
              ),
              if (project.image2.isNotEmpty)
                Expanded(
                  child: Image.asset(
                    project.image2,
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _chip(String label, bool filled) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: filled
            ? AppTheme.accent
            : (_hovered ? const Color(0xFF3B1D5E) : AppTheme.surfaceLight),
        borderRadius: BorderRadius.circular(3),
        border: Border.all(
          color: _hovered ? AppTheme.accentLight : Colors.transparent,
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11.5,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ProjectItem project = widget.project;
    return MouseRegion(
      cursor: project.liveUrl.isNotEmpty
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
        transform: Matrix4.identity()
          ..translateByDouble(0, _hovered ? -10 : 0, 0, 1)
          ..scaleByDouble(_hovered ? 1.025 : 1, _hovered ? 1.025 : 1, 1, 1),
        transformAlignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: _hovered ? AppTheme.accent : AppTheme.border,
            width: _hovered ? 1.6 : 1,
          ),
          boxShadow: _hovered
              ? const <BoxShadow>[
                  BoxShadow(
                    color: Color(0x73A026E8),
                    blurRadius: 34,
                    offset: Offset(0, 18),
                  ),
                ]
              : const <BoxShadow>[],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _cover(),
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: <Widget>[
                      if (project.category.isNotEmpty)
                        _chip(project.category, true),
                      if (project.featured) _chip('Featured', false),
                    ],
                  ),
                  const SizedBox(height: 16),
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 300),
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      color: _hovered
                          ? AppTheme.accentLight
                          : AppTheme.textPrimary,
                    ),
                    child: Text(project.title),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    project.description,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: project.tech
                        .map((String tech) => _chip(tech, false))
                        .toList(),
                  ),
                  if (project.liveUrl.isNotEmpty) ...<Widget>[
                    const SizedBox(height: 20),
                    TextButton.icon(
                      onPressed: _openLive,
                      icon: const Icon(Icons.arrow_outward, size: 17),
                      label: const Text('View Live'),
                      style: TextButton.styleFrom(
                        foregroundColor: AppTheme.accentLight,
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
