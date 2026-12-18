import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/profile_data.dart';
import '../theme/app_theme.dart';
import 'hover_lift.dart';
import 'reveal_on_scroll.dart';
import 'section_title.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({required this.profile, super.key});
  final ProfileData profile;

  Future<void> _open(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, webOnlyWindowName: '_blank');
    }
  }

  Widget _tile(IconData icon, String label, String value, VoidCallback onTap) {
    return HoverLift(
      child: Material(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(6),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(6),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: AppTheme.border),
            ),
            child: Row(
              children: <Widget>[
                Container(
                  width: 46,
                  height: 46,
                  color: AppTheme.accent,
                  child: Icon(icon, color: Colors.white, size: 21),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        label,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        value,
                        style: const TextStyle(
                          color: AppTheme.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_outward,
                  size: 18,
                  color: AppTheme.accentLight,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const SectionTitle(
          kicker: 'Contact',
          title: "Let's Build Something",
          subtitle: 'Have a Flutter project in mind? My inbox is open.',
        ),
        const SizedBox(height: 36),
        LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final int columns = constraints.maxWidth > 760 ? 2 : 1;
            const double spacing = 20;
            final double tileWidth =
                (constraints.maxWidth - spacing * (columns - 1)) / columns;
            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: <Widget>[
                for (int i = 0; i < tiles.length; i++)
                  SizedBox(
                    width: tileWidth,
                    child: RevealOnScroll(
                      delay: Duration(milliseconds: (i % columns) * 130),
                      child: tiles[i],
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 24),
        RevealOnScroll(
          child: Row(
            children: <Widget>[
              const Icon(
                Icons.location_on_outlined,
                color: AppTheme.accentLight,
                size: 19,
              ),
              const SizedBox(width: 8),
              Text(
                profile.location,
                style: const TextStyle(color: AppTheme.textSecondary),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
