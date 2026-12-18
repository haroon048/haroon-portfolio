import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'reveal_on_scroll.dart';
import 'service_card.dart';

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

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 56),
      decoration: const BoxDecoration(gradient: AppTheme.accentGradient),
      child: Column(
        children: <Widget>[
          const RevealOnScroll(
            child: Text(
              'My Services',
              style: TextStyle(
                color: Colors.white,
                fontSize: 34,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 14),
          RevealOnScroll(
            builder: (BuildContext context, bool revealed) => AnimatedContainer(
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeOutCubic,
              width: revealed ? 96 : 0,
              height: 3,
              color: Colors.white,
            ),
          ),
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
                      child: RevealOnScroll(
                        delay: Duration(milliseconds: (i % columns) * 130),
                        child: ServiceCard(
                          icon: _services[i].$1,
                          title: _services[i].$2,
                          description: _services[i].$3,
                          white: i.isEven,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
