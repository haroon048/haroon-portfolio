import 'package:flutter/material.dart';

import '../models/profile_data.dart';
import '../theme/app_theme.dart';
import 'fade_in.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({
    required this.profile,
    required this.onNavigate,
    super.key,
  });

  final ProfileData profile;
  final void Function(String section) onNavigate;

  Widget _photo(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppTheme.teal, width: 3),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: ClipOval(
        child: Image.asset(
          profile.photo,
          fit: BoxFit.cover,
          errorBuilder:
              (BuildContext context, Object error, StackTrace? stack) {
                return Container(
                  color: AppTheme.surface,
                  child: const Icon(
                    Icons.person,
                    size: 64,
                    color: Colors.white54,
                  ),
                );
              },
        ),
      ),
    );
  }

  Widget _text(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF134E4A),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppTheme.tealLight,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                profile.availability,
                style: const TextStyle(
                  color: AppTheme.tealLight,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(profile.name, style: Theme.of(context).textTheme.displayLarge),
        const SizedBox(height: 8),
        Text(
          profile.role,
          style: const TextStyle(
            color: AppTheme.tealLight,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          profile.tagline,
          style: Theme.of(context).textTheme.bodyLarge
              ?.copyWith(fontSize: 18, color: AppTheme.textPrimary),
        ),
        const SizedBox(height: 12),
        Text(profile.about, style: Theme.of(context).textTheme.bodyLarge),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: <Widget>[
            ElevatedButton(
              onPressed: () => onNavigate('projects'),
              child: const Text('View Projects'),
            ),
            OutlinedButton(
              onPressed: () => onNavigate('contact'),
              child: const Text('Get in Touch'),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool wide = width > 900;
    final Widget content = wide
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Expanded(child: _text(context)),
              const SizedBox(width: 48),
              _photo(260),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Center(child: _photo(180)),
              const SizedBox(height: 28),
              _text(context),
            ],
          );
    return FadeIn(child: content);
  }
}
