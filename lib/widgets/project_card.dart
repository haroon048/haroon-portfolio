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
    if (widget.project.liveUrl.isEmpty) {
      return;
    }
    final Uri uri = Uri.parse(widget.project.liveUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Widget _phone(String path, double height) {
    return Container(
      width: height * 0.48,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFF050A14),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFF3A5878), width: 2),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x80000000),
            blurRadius: 22,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.asset(
          path,
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
          errorBuilder:
              (BuildContext context, Object error, StackTrace? stack) {
                return Container(
                  color: AppTheme.surfaceLight,
                  child: const Icon(
                    Icons.image_not_supported,
                    color: Colors.white54,
                  ),
                );
              },
        ),
      ),
    );
  }

  Widget _cover() {
    final ProjectItem project = widget.project;
    final double height = widget.large ? 320 : 258;
    return Container(
      height: height,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: <Color>[
            Color(0xFF0C2B3A),
            Color(0xFF10233F),
            Color(0xFF172554),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: <Widget>[
          Positioned(
            right: -40,
            top: -60,
            child: Container(
              width: 190,
              height: 190,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: <Color>[Color(0x402DD4BF), Colors.transparent],
                ),
              ),
            ),
          ),
          if (project.image.isEmpty)
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Container(
                    width: 92,
                    height: 92,
                    decoration: BoxDecoration(
                      gradient: AppTheme.accentGradient,
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: const <BoxShadow>[
                        BoxShadow(
                          color: Color(0x402DD4BF),
                          blurRadius: 28,
                          offset: Offset(0, 12),
                        ),
                      ],
                    ),
                    child: Icon(
                      project.category.contains('Food')
                          ? Icons.restaurant
                          : project.category.contains('Nanny')
                          ? Icons.child_care
                          : Icons.apps,
                      color: const Color(0xFF04211D),
                      size: 46,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    project.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            )
          else
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 22),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Transform.rotate(
                      angle: -0.025,
                      child: _phone(project.image, height - 34),
                    ),
                    if (project.image2.isNotEmpty) ...<Widget>[
                      const SizedBox(width: 18),
                      Transform.translate(
                        offset: const Offset(0, 18),
                        child: Transform.rotate(
                          angle: 0.025,
                          child: _phone(project.image2, height - 34),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          if (project.category.isNotEmpty)
            Positioned(
              top: 14,
              left: 14,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xE60A1428),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: const Color(0xFF2A5A68)),
                ),
                child: Text(
                  project.category,
                  style: const TextStyle(
                    color: AppTheme.tealLight,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          if (project.featured)
            Positioned(
              top: 14,
              right: 14,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  gradient: AppTheme.accentGradient,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(Icons.star, size: 13, color: Color(0xFF04211D)),
                    SizedBox(width: 5),
                    Text(
                      'Featured',
                      style: TextStyle(
                        color: Color(0xFF04211D),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _body(BuildContext context) {
    final ProjectItem project = widget.project;
    return Padding(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            project.title,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontSize: widget.large ? 26 : 21),
          ),
          const SizedBox(height: 9),
          Text(
            project.description,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: project.tech
                .map(
                  (String tag) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D1B31),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: AppTheme.border),
                    ),
                    child: Text(
                      tag,
                      style: const TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          if (project.imageLabel.isNotEmpty) ...<Widget>[
            const SizedBox(height: 13),
            Row(
              children: <Widget>[
                const Icon(
                  Icons.photo_camera_outlined,
                  size: 15,
                  color: AppTheme.tealLight,
                ),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    project.imageLabel,
                    style: const TextStyle(
                      color: AppTheme.textMuted,
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),
          ],
          if (project.liveUrl.isNotEmpty) ...<Widget>[
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _openLive,
              icon: const Icon(Icons.open_in_new, size: 16),
              label: const Text('View live'),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool sideBySide =
        widget.large && MediaQuery.of(context).size.width > 860;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _hovered ? -6 : 0, 0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          boxShadow: _hovered
              ? const <BoxShadow>[
                  BoxShadow(
                    color: Color(0x402DD4BF),
                    blurRadius: 34,
                    offset: Offset(0, 16),
                  ),
                ]
              : const <BoxShadow>[
                  BoxShadow(
                    color: Color(0x33000000),
                    blurRadius: 18,
                    offset: Offset(0, 8),
                  ),
                ],
        ),
        child: Card(
          clipBehavior: Clip.antiAlias,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(26),
            side: BorderSide(color: _hovered ? AppTheme.teal : AppTheme.border),
          ),
          child: sideBySide
              ? IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Expanded(flex: 5, child: _cover()),
                      Expanded(flex: 4, child: _body(context)),
                    ],
                  ),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[_cover(), _body(context)],
                ),
        ),
      ),
    );
  }
}
