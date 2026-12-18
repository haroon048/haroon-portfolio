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
      await launchUrl(uri, webOnlyWindowName: '_blank');
    }
  }

  Future<void> _downloadCv() async {
    await _open('assets/assets/docs/Muhammad-Haroon-Flutter-CV.pdf');
  }

  Widget _social(IconData icon, String url, String tooltip) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(4),
        child: InkWell(
          onTap: () => _open(url),
          borderRadius: BorderRadius.circular(4),
          child: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: AppTheme.border),
            ),
            child: Icon(icon, color: Colors.white, size: 19),
          ),
        ),
      ),
    );
  }

  Widget _portrait(double height) {
    return SizedBox(
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          ColorFiltered(
            colorFilter: const ColorFilter.matrix(<double>[
              0.2126,
              0.7152,
              0.0722,
              0,
              0,
              0.2126,
              0.7152,
              0.0722,
              0,
              0,
              0.2126,
              0.7152,
              0.0722,
              0,
              0,
              0,
              0,
              0,
              1,
              0,
            ]),
            child: Image.asset(
              profile.photo.isEmpty
                  ? 'assets/images/profile.png'
                  : profile.photo,
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
            ),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: <Color>[
                  AppTheme.background,
                  Colors.transparent,
                  AppTheme.background,
                ],
                stops: <double>[0, 0.28, 1],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: <Color>[Colors.transparent, AppTheme.background],
                stops: <double>[0.72, 1],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _copy(BuildContext context, bool wide) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Text(
          "Hi, I'm",
          style: TextStyle(
            color: AppTheme.accentLight,
            fontSize: wide ? 24 : 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          profile.name,
          style: Theme.of(context).textTheme.displayLarge
              ?.copyWith(fontSize: wide ? 58 : 40),
        ),
        const SizedBox(height: 14),
        Text(
          profile.role,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 22),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            profile.tagline,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          profile.availability,
          style: const TextStyle(
            color: AppTheme.accentLight,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 56),
        OutlinedButton.icon(
          onPressed: _downloadCv,
          icon: const Icon(Icons.download_outlined, size: 19),
          label: const Text('Download CV'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool wide = width > 900;
    final Widget socials = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        _social(Icons.code_outlined, profile.github, 'GitHub'),
        const SizedBox(height: 12),
        _social(Icons.work_outline, profile.linkedin, 'LinkedIn'),
        const SizedBox(height: 12),
        _social(Icons.email_outlined, 'mailto:${profile.email}', 'Email'),
      ],
    );
    return FadeIn(
      child: Container(
        color: AppTheme.background,

        child: wide
            ? SizedBox(
                height: 620,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Expanded(
                      flex: 6,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 48),
                        child: _copy(context, true),
                      ),
                    ),
                    const SizedBox(width: 36),
                    Expanded(flex: 5, child: _portrait(620)),
                    const SizedBox(width: 22),
                    socials,
                  ],
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  _copy(context, false),
                  const SizedBox(height: 36),
                  _portrait(440),
                  const SizedBox(height: 22),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      _social(Icons.code_outlined, profile.github, 'GitHub'),
                      const SizedBox(width: 12),
                      _social(Icons.work_outline, profile.linkedin, 'LinkedIn'),
                      const SizedBox(width: 12),
                      _social(
                        Icons.email_outlined,
                        'mailto:${profile.email}',
                        'Email',
                      ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}
