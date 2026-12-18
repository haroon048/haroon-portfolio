import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class NavBar extends StatefulWidget {
  const NavBar({required this.onNavigate, super.key});
  final void Function(String section) onNavigate;

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  String _active = 'home';
  String _hovered = '';
  bool _logoHovered = false;
  static const List<(String, String)> _items = <(String, String)>[
    ('Home', 'home'),
    ('Portfolio', 'projects'),
    ('About', 'about'),
    ('Skills', 'skills'),
    ('Experience', 'experience'),
    ('Contact', 'contact'),
  ];

  void _go(String section) {
    setState(() => _active = section);
    widget.onNavigate(section);
  }

  Widget _link(String label, String section) {
    final bool active = _active == section;
    final bool hovered = _hovered == section;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = section),
      onExit: (_) => setState(() => _hovered = ''),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
        transform: Matrix4.identity()
          ..translateByDouble(0, hovered && !active ? -3 : 0, 0, 1),
        decoration: BoxDecoration(
          color: active
              ? AppTheme.accent
              : (hovered ? const Color(0xFF3B1D5E) : Colors.transparent),
          borderRadius: BorderRadius.circular(2),
          boxShadow: hovered
              ? const <BoxShadow>[
                  BoxShadow(color: Color(0x59A026E8), blurRadius: 18),
                ]
              : const <BoxShadow>[],
        ),
        child: InkWell(
          onTap: () => _go(section),
          borderRadius: BorderRadius.circular(2),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 280),
              style: TextStyle(
                color: hovered && !active ? AppTheme.accentLight : Colors.white,
                fontSize: 15,
                fontWeight: active || hovered
                    ? FontWeight.w600
                    : FontWeight.w400,
                fontFamily: 'Poppins',
              ),
              child: Text(label),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool narrow = MediaQuery.of(context).size.width < 900;
    return Container(
      color: AppTheme.background,
      padding: EdgeInsets.symmetric(horizontal: narrow ? 20 : 48, vertical: 18),
      child: Row(
        children: <Widget>[
          MouseRegion(
            cursor: SystemMouseCursors.click,
            onEnter: (_) => setState(() => _logoHovered = true),
            onExit: (_) => setState(() => _logoHovered = false),
            child: InkWell(
              onTap: () => _go('home'),
              child: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 280),
                style: TextStyle(
                  color: _logoHovered ? AppTheme.accentLight : Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3,
                  fontFamily: 'Poppins',
                ),
                child: const Text('Portfolio.'),
              ),
            ),
          ),
          const Spacer(),
          if (narrow)
            PopupMenuButton<String>(
              icon: const Icon(Icons.menu, color: Colors.white),
              color: AppTheme.surface,
              onSelected: _go,
              itemBuilder: (BuildContext context) => _items
                  .map(
                    ((String, String) item) => PopupMenuItem<String>(
                      value: item.$2,
                      child: Text(item.$1),
                    ),
                  )
                  .toList(),
            )
          else
            Row(
              children: _items
                  .map(((String, String) item) => _link(item.$1, item.$2))
                  .toList(),
            ),
        ],
      ),
    );
  }
}
