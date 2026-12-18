import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class HoverLift extends StatefulWidget {
  const HoverLift({
    required this.child,
    this.borderRadius = 6,
    this.lift = -7,
    this.scale = 1.018,
    super.key,
  });

  final Widget child;
  final double borderRadius;
  final double lift;
  final double scale;

  @override
  State<HoverLift> createState() => _HoverLiftState();
}

class _HoverLiftState extends State<HoverLift> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        transform: Matrix4.identity()
          ..translateByDouble(0, _hovered ? widget.lift : 0, 0, 1)
          ..scaleByDouble(
            _hovered ? widget.scale : 1,
            _hovered ? widget.scale : 1,
            1,
            1,
          ),
        transformAlignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          border: Border.all(
            color: _hovered ? AppTheme.accent : Colors.transparent,
            width: 1.4,
          ),
          boxShadow: _hovered
              ? const <BoxShadow>[
                  BoxShadow(
                    color: Color(0x66A026E8),
                    blurRadius: 28,
                    offset: Offset(0, 14),
                  ),
                ]
              : const <BoxShadow>[],
        ),
        child: widget.child,
      ),
    );
  }
}
