import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class ServiceCard extends StatefulWidget {
  const ServiceCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.white,
    super.key,
  });

  final IconData icon;
  final String title;
  final String description;
  final bool white;

  @override
  State<ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final bool inverted = widget.white != _hovered;
    final Color bg = inverted ? Colors.white : const Color(0xFF161616);
    final Color title = inverted ? const Color(0xFF111111) : Colors.white;
    final Color body = inverted
        ? const Color(0xFF444444)
        : AppTheme.textSecondary;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
        transform: Matrix4.identity()
          ..translateByDouble(0, _hovered ? -10 : 0, 0, 1)
          ..scaleByDouble(_hovered ? 1.03 : 1, _hovered ? 1.03 : 1, 1, 1),
        transformAlignment: Alignment.center,
        padding: const EdgeInsets.all(26),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: _hovered ? Colors.white : Colors.transparent,
            width: 1.4,
          ),
          boxShadow: _hovered
              ? const <BoxShadow>[
                  BoxShadow(
                    color: Color(0x88000000),
                    blurRadius: 30,
                    offset: Offset(0, 16),
                  ),
                ]
              : const <BoxShadow>[],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            AnimatedContainer(
              duration: const Duration(milliseconds: 320),
              curve: Curves.easeOutCubic,
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: _hovered ? AppTheme.accent : Colors.transparent,
                borderRadius: BorderRadius.circular(6),
              ),
              child: AnimatedScale(
                scale: _hovered ? 1.18 : 1,
                duration: const Duration(milliseconds: 320),
                curve: Curves.easeOutBack,
                child: Icon(
                  widget.icon,
                  color: _hovered ? Colors.white : AppTheme.accent,
                  size: 34,
                ),
              ),
            ),
            const SizedBox(height: 20),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 320),
              style: TextStyle(
                color: title,
                fontSize: 19,
                fontWeight: FontWeight.w600,
                height: 1.35,
                fontFamily: 'Poppins',
              ),
              child: Text(widget.title),
            ),
            const SizedBox(height: 12),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 320),
              style: TextStyle(
                color: body,
                fontSize: 14.5,
                height: 1.6,
                fontFamily: 'Poppins',
              ),
              child: Text(widget.description),
            ),
          ],
        ),
      ),
    );
  }
}
