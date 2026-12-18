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
    return Material(
      color: active ? AppTheme.accent : Colors.transparent,
      borderRadius: BorderRadius.circular(2),
      child: InkWell(
        onTap: () => _go(section),
        borderRadius: BorderRadius.circular(2),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
          child: Text(
            label,
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: active ? FontWeight.w600 : FontWeight.w400,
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
          InkWell(
            onTap: () => _go('home'),
            child: const Text(
              'Portfolio.',
              style: TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.3,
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
