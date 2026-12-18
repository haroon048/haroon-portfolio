import 'package:flutter/material.dart';

import '../models/profile_data.dart';
import '../theme/app_theme.dart';
import 'hover_lift.dart';
import 'reveal_on_scroll.dart';
import 'section_title.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({required this.profile, super.key});
  final ProfileData profile;

  Widget _card(IconData icon, String title, String value, int delayMs) {
    return RevealOnScroll(
      delay: Duration(milliseconds: delayMs),
      child: HoverLift(
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: AppTheme.border),
          ),
          child: Row(
            children: <Widget>[
              Icon(icon, color: AppTheme.accentLight, size: 28),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      value,
                      style: const TextStyle(
                        color: AppTheme.textSecondary,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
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
    final Widget cards = Column(
      children: <Widget>[
        _card(
          Icons.flutter_dash_outlined,
          profile.role,
          'Flutter, Dart and Provider state management',
          0,
        ),
        const SizedBox(height: 18),
        _card(
          Icons.cloud_outlined,
          'Firebase Backend',
          'Authentication, Firestore, FCM and Cloudinary',
          130,
        ),
        const SizedBox(height: 18),
        _card(
          Icons.school_outlined,
          'BSCS Final Year',
          'KFUEIT, Rahim Yar Khan',
          260,
        ),
      ],
    );
    final Widget copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const SectionTitle(
          kicker: 'About Me',
          title: 'Building complete Flutter products',
        ),
        const SizedBox(height: 24),
        RevealOnScroll(
          delay: const Duration(milliseconds: 120),
          child: Text(
            profile.about,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
        const SizedBox(height: 22),
        RevealOnScroll(
          delay: const Duration(milliseconds: 240),
          child: Text(
            profile.tagline,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              height: 1.5,
            ),
          ),
        ),
        const SizedBox(height: 22),
        RevealOnScroll(
          delay: const Duration(milliseconds: 360),
          child: Row(
            children: <Widget>[
              const Icon(
                Icons.location_on_outlined,
                color: AppTheme.accentLight,
                size: 20,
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
    return wide
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(child: cards),
              const SizedBox(width: 56),
              Expanded(child: copy),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[copy, const SizedBox(height: 32), cards],
          );
  }
}
