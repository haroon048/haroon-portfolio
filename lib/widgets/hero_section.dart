import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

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

  Future<void> _open(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Widget _chip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFF0D1B31),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppTheme.border),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: AppTheme.textSecondary,
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _badge(String value, String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: const Color(0xF20E1B33),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1D4E5E)),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x66000000),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, color: AppTheme.tealLight, size: 20),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                value,
                style: const TextStyle(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w900,
                  fontSize: 15,
                ),
              ),
              Text(
                label,
                style: const TextStyle(
                  color: AppTheme.textMuted,
                  fontSize: 11.5,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _photoCard(bool wide) {
    final double width = wide ? 340 : 280;
    return SizedBox(
      width: width,
      height: width * 1.18,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Positioned.fill(
            child: Transform.rotate(
              angle: 0.035,
              child: Container(
                decoration: BoxDecoration(
                  gradient: AppTheme.accentGradient,
                  borderRadius: BorderRadius.circular(32),
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              margin: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: const Color(0xFF2A4A6B)),
                boxShadow: const <BoxShadow>[
                  BoxShadow(
                    color: Color(0x802DD4BF),
                    blurRadius: 42,
                    offset: Offset(0, 18),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(29),
                child: Image.asset(
                  profile.photo,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                  errorBuilder:
                      (BuildContext context, Object error, StackTrace? stack) {
                        return Container(
                          color: AppTheme.surface,
                          child: const Icon(
                            Icons.person,
                            size: 72,
                            color: Colors.white54,
                          ),
                        );
                      },
                ),
              ),
            ),
          ),
          Positioned(
            left: -18,
            bottom: 34,
            child: _badge(
              '93.87%',
              'TOMATODOC accuracy',
              Icons.psychology_outlined,
            ),
          ),
          Positioned(
            right: -10,
            top: 26,
            child: _badge(
              'Flutter + Firebase',
              'Production apps',
              Icons.phone_iphone_outlined,
            ),
          ),
        ],
      ),
    );
  }

  Widget _text(BuildContext context, bool wide) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
          decoration: BoxDecoration(
            color: const Color(0xFF0B2B33),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: const Color(0xFF155E63)),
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
              const SizedBox(width: 9),
              Flexible(
                child: Text(
                  profile.availability,
                  style: const TextStyle(
                    color: AppTheme.tealLight,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          "HELLO, I'M",
          style: TextStyle(
            color: AppTheme.cyan,
            fontSize: 13,
            fontWeight: FontWeight.w900,
            letterSpacing: 3,
          ),
        ),
        const SizedBox(height: 10),
        ShaderMask(
          shaderCallback: (Rect bounds) =>
              AppTheme.accentGradient.createShader(bounds),
          child: Text(
            profile.name,
            style:
                (wide
                        ? Theme.of(context).textTheme.displayLarge
                        : Theme.of(context).textTheme.displayMedium)
                    ?.copyWith(color: Colors.white),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          profile.role,
          style: const TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 24,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          profile.tagline,
          style: const TextStyle(
            color: AppTheme.tealLight,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Text(
            profile.about,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 9,
          runSpacing: 9,
          children: <Widget>[
            _chip('Flutter'),
            _chip('Dart'),
            _chip('Firebase'),
            _chip('Provider'),
            _chip('REST APIs'),
          ],
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: <Widget>[
            ElevatedButton.icon(
              onPressed: () => onNavigate('projects'),
              icon: const Icon(Icons.rocket_launch_outlined, size: 18),
              label: const Text('View Projects'),
            ),
            OutlinedButton.icon(
              onPressed: () => onNavigate('contact'),
              icon: const Icon(Icons.mail_outline, size: 18),
              label: const Text('Get in Touch'),
            ),
            IconButton.outlined(
              onPressed: () => _open(profile.github),
              icon: const Icon(Icons.code_outlined),
              tooltip: 'GitHub',
            ),
            IconButton.outlined(
              onPressed: () => _open(profile.linkedin),
              icon: const Icon(Icons.work_outline),
              tooltip: 'LinkedIn',
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool wide = width > 920;
    return FadeIn(
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: wide ? 44 : 24,
          vertical: wide ? 48 : 34,
        ),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: <Color>[
              Color(0xFF0D1D3A),
              Color(0xFF081426),
              Color(0xFF0A1F2E),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: AppTheme.border),
          boxShadow: const <BoxShadow>[
            BoxShadow(
              color: Color(0x66000000),
              blurRadius: 36,
              offset: Offset(0, 18),
            ),
          ],
        ),
        child: Stack(
          children: <Widget>[
            Positioned(
              right: -70,
              top: -90,
              child: Container(
                width: 260,
                height: 260,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: <Color>[Color(0x332DD4BF), Colors.transparent],
                  ),
                ),
              ),
            ),
            Positioned(
              left: -80,
              bottom: -110,
              child: Container(
                width: 280,
                height: 280,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: <Color>[Color(0x2A818CF8), Colors.transparent],
                  ),
                ),
              ),
            ),
            wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Expanded(child: _text(context, true)),
                      const SizedBox(width: 52),
                      _photoCard(true),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Center(child: _photoCard(false)),
                      const SizedBox(height: 36),
                      _text(context, false),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}
