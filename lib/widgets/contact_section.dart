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

  Widget _linkTile({
    required IconData icon,
    required String label,
    required String value,
    required VoidCallback onTap,
  }) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: AppTheme.tealLight),
        title: Text(label),
        subtitle: Text(value),
        trailing: const Icon(Icons.open_in_new, size: 18),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FadeIn(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const SectionTitle(
            kicker: 'Contact',
            title: 'Let’s build something',
            subtitle: 'Have a Flutter project in mind? My inbox is open.',
          ),
          const SizedBox(height: 24),
          _linkTile(
            icon: Icons.email_outlined,
            label: 'Email',
            value: profile.email,
            onTap: () => _open('mailto:${profile.email}'),
          ),
          const SizedBox(height: 12),
          _linkTile(
            icon: Icons.phone_outlined,
            label: 'Phone / WhatsApp',
            value: profile.phone,
            onTap: () => _open('tel:${profile.phone.replaceAll(' ', '')}'),
          ),
          const SizedBox(height: 12),
          _linkTile(
            icon: Icons.code_outlined,
            label: 'GitHub',
            value: profile.github,
            onTap: () => _open(profile.github),
          ),
          const SizedBox(height: 12),
          _linkTile(
            icon: Icons.work_outline,
            label: 'LinkedIn',
            value: profile.linkedin,
            onTap: () => _open(profile.linkedin),
          ),
          const SizedBox(height: 12),
          _linkTile(
            icon: Icons.location_on_outlined,
            label: 'Location',
            value: profile.location,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
