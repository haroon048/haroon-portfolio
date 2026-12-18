import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'fade_in.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  static const List<(IconData, String, String)>
  _services = <(IconData, String, String)>[
    (
      Icons.phone_iphone_outlined,
      'Flutter App Development',
      'Cross-platform mobile apps with Flutter, Dart and Provider state management.',
    ),
    (
      Icons.cloud_outlined,
      'Firebase & Backend',
      'Firebase Authentication, Cloud Firestore, Cloudinary media and Python APIs.',
    ),
    (
      Icons.design_services_outlined,
      'UI Design',
      'Responsive, clean interfaces that work across mobile, tablet and desktop.',
    ),
    (
      Icons.bug_report_outlined,
      'Bug Fixing',
      'Fixing bugs, polishing production features and testing on real devices.',
    ),
  ];

  Widget _card((IconData, String, String) service, bool white) {
    final Color bg = white ? Colors.white : const Color(0xFF161616);
    final Color title = white ? const Color(0xFF111111) : Colors.white;
    final Color body = white ? const Color(0xFF444444) : AppTheme.textSecondary;
    return Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(service.$1, color: AppTheme.accent, size: 34),
          const SizedBox(height: 20),
          Text(
            service.$2,
            style: TextStyle(
              color: title,
              fontSize: 19,
              fontWeight: FontWeight.w600,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            service.$3,
            style: TextStyle(color: body, fontSize: 14.5, height: 1.6),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FadeIn(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 56),
        decoration: const BoxDecoration(gradient: AppTheme.accentGradient),
        child: Column(
          children: <Widget>[
            const Text(
              'My Services',
              style: TextStyle(
                color: Colors.white,
                fontSize: 34,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 14),
            Container(width: 64, height: 3, color: Colors.white),
            const SizedBox(height: 40),
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final int columns = constraints.maxWidth > 1020
                    ? 4
                    : constraints.maxWidth > 620
                    ? 2
                    : 1;
                const double spacing = 20;
                final double cardWidth =
                    (constraints.maxWidth - spacing * (columns - 1)) / columns;
                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: <Widget>[
                    for (int i = 0; i < _services.length; i++)
                      SizedBox(
                        width: cardWidth,
                        child: _card(_services[i], i.isEven),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
