import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'reveal_on_scroll.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle({
    required this.kicker,
    required this.title,
    this.subtitle = '',
    this.centered = false,
    super.key,
  });
  final String kicker;
  final String title;
  final String subtitle;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    return RevealOnScroll(
      builder: (BuildContext context, bool revealed) => Column(
        crossAxisAlignment: centered
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            kicker,
            style: const TextStyle(
              color: AppTheme.accentLight,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: centered ? TextAlign.center : TextAlign.start,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 14),
          AnimatedContainer(
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeOutCubic,
            width: revealed ? 96 : 0,
            height: 3,
            color: AppTheme.accent,
          ),
          if (subtitle.isNotEmpty) ...<Widget>[
            const SizedBox(height: 16),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Text(
                subtitle,
                textAlign: centered ? TextAlign.center : TextAlign.start,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
