import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/profile_data.dart';
import '../theme/app_theme.dart';
import 'fade_in.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({
    required this.profile,
    required this.onNavigate,
    super.key,
  });
  final ProfileData profile;
  final void Function(String section) onNavigate;

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> {
  bool _cvHovered = false;
  String _socialHovered = '';

  ProfileData get profile => widget.profile;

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
    final bool hovered = _socialHovered == tooltip;
    return Tooltip(
      message: tooltip,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _socialHovered = tooltip),
        onExit: (_) => setState(() => _socialHovered = ''),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          transform: Matrix4.identity()
            ..translateByDouble(0, hovered ? -5 : 0, 0, 1)
            ..scaleByDouble(hovered ? 1.12 : 1, hovered ? 1.12 : 1, 1, 1),
          transformAlignment: Alignment.center,
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: hovered ? AppTheme.accent : AppTheme.surface,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: hovered ? AppTheme.accentLight : AppTheme.border,
            ),
            boxShadow: hovered
                ? const <BoxShadow>[
                    BoxShadow(
                      color: Color(0x66A026E8),
                      blurRadius: 20,
                      offset: Offset(0, 8),
                    ),
                  ]
                : const <BoxShadow>[],
          ),
          child: InkWell(
            onTap: () => _open(url),
            borderRadius: BorderRadius.circular(4),
            child: Icon(icon, color: Colors.white, size: 19),
          ),
        ),
      ),
    );
  }

  Widget _cvButton() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _cvHovered = true),
      onExit: (_) => setState(() => _cvHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
        transform: Matrix4.identity()
          ..translateByDouble(0, _cvHovered ? -4 : 0, 0, 1)
          ..scaleByDouble(_cvHovered ? 1.05 : 1, _cvHovered ? 1.05 : 1, 1, 1),
        transformAlignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color: _cvHovered ? AppTheme.accent : AppTheme.background,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: AppTheme.accent, width: 1.4),
          boxShadow: _cvHovered
              ? const <BoxShadow>[
                  BoxShadow(
                    color: Color(0x73A026E8),
                    blurRadius: 26,
                    offset: Offset(0, 12),
                  ),
                ]
              : const <BoxShadow>[],
        ),
        child: InkWell(
          onTap: _downloadCv,
          borderRadius: BorderRadius.circular(999),
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 34, vertical: 18),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(Icons.download_outlined, size: 19, color: Colors.white),
                SizedBox(width: 10),
                Text(
                  'Download CV',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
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
        FadeIn(
          child: Text(
            "Hi, I'm",
            style: TextStyle(
              color: AppTheme.accentLight,
              fontSize: wide ? 24 : 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 12),
        FadeIn(
          delay: const Duration(milliseconds: 130),
          child: Text(
            profile.name,
            style: Theme.of(context).textTheme.displayLarge
                ?.copyWith(fontSize: wide ? 58 : 40),
          ),
        ),
        const SizedBox(height: 14),
        FadeIn(
          delay: const Duration(milliseconds: 260),
          child: Text(
            profile.role,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 22),
        FadeIn(
          delay: const Duration(milliseconds: 390),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              profile.tagline,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ),
        const SizedBox(height: 18),
        FadeIn(
          delay: const Duration(milliseconds: 520),
          child: Text(
            profile.availability,
            style: const TextStyle(
              color: AppTheme.accentLight,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 56),
        FadeIn(
          delay: const Duration(milliseconds: 650),
          child: Align(alignment: Alignment.centerLeft, child: _cvButton()),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool wide = width > 900;
    final Widget socials = FadeIn(
      delay: const Duration(milliseconds: 780),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          _social(Icons.code_outlined, profile.github, 'GitHub'),
          const SizedBox(height: 12),
          _social(Icons.work_outline, profile.linkedin, 'LinkedIn'),
          const SizedBox(height: 12),
          _social(Icons.email_outlined, 'mailto:${profile.email}', 'Email'),
        ],
      ),
    );
    return Container(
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
                  Expanded(
                    flex: 5,
                    child: FadeIn(
                      delay: const Duration(milliseconds: 220),
                      child: _portrait(620),
                    ),
                  ),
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
                FadeIn(
                  delay: const Duration(milliseconds: 220),
                  child: _portrait(440),
                ),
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
    );
  }
}
