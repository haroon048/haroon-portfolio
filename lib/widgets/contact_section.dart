import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/profile_data.dart';
import '../theme/app_theme.dart';
import 'fade_in.dart';
import 'section_title.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({required this.profile, super.key});
  final ProfileData profile;

  Future<void> _open(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Widget _tile(IconData icon, String label, String value, VoidCallback onTap) {
    return Material(
      color: const Color(0xFF0B1730),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.border),
          ),
          child: Row(
            children: <Widget>[
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFF0B2B33),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFF155E63)),
                ),
                child: Icon(icon, color: AppTheme.tealLight, size: 21),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      label,
                      style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      value,
                      style: const TextStyle(
                        color: AppTheme.textMuted,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_outward,
                size: 18,
                color: AppTheme.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool wide = MediaQuery.of(context).size.width > 900;
    final List<Widget> tiles = <Widget>[
      _tile(
        Icons.email_outlined,
        'Email',
        profile.email,
        () => _open('mailto:${profile.email}'),
      ),
      _tile(
        Icons.phone_outlined,
        'Phone / WhatsApp',
        profile.phone,
        () => _open('tel:${profile.phone.replaceAll(' ', '')}'),
      ),
      _tile(
        Icons.code_outlined,
        'GitHub',
        profile.github,
        () => _open(profile.github),
      ),
      _tile(
        Icons.work_outline,
        'LinkedIn',
        profile.linkedin,
        () => _open(profile.linkedin),
      ),
    ];
    return FadeIn(
      child: Container(
        padding: EdgeInsets.all(wide ? 36 : 24),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: <Color>[
              Color(0xFF0D2B3A),
              Color(0xFF0B1730),
              Color(0xFF17143A),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: AppTheme.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SectionTitle(
              kicker: 'Contact',
              title: "Let's build something",
              subtitle: 'Have a Flutter project in mind? My inbox is open.',
            ),
            const SizedBox(height: 26),
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final int columns = constraints.maxWidth > 760 ? 2 : 1;
                const double spacing = 14;
                final double tileWidth =
                    (constraints.maxWidth - spacing * (columns - 1)) / columns;
                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: tiles
                      .map(
                        (Widget tile) =>
                            SizedBox(width: tileWidth, child: tile),
                      )
                      .toList(),
                );
              },
            ),
            const SizedBox(height: 18),
            Row(
              children: <Widget>[
                const Icon(
                  Icons.location_on_outlined,
                  color: AppTheme.tealLight,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Text(
                  profile.location,
                  style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
