import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class NavBar extends StatelessWidget {
  const NavBar({required this.onNavigate, super.key});
  final void Function(String section) onNavigate;

  Widget _link(String label, String section) {
    return TextButton(onPressed: () => onNavigate(section), child: Text(label));
  }

  @override
  Widget build(BuildContext context) {
    final bool narrow = MediaQuery.of(context).size.width < 760;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: <Color>[Color(0xFF0A1428), Color(0xFF08101F)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        border: Border(bottom: BorderSide(color: AppTheme.border)),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: AppTheme.accentGradient,
              borderRadius: BorderRadius.circular(14),
              boxShadow: const <BoxShadow>[
                BoxShadow(
                  color: Color(0x552DD4BF),
                  blurRadius: 18,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: const Center(
              child: Text(
                'MH',
                style: TextStyle(
                  color: Color(0xFF04211D),
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  'Muhammad Haroon',
                  style: TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  'Flutter Developer',
                  style: TextStyle(color: AppTheme.tealLight, fontSize: 12.5),
                ),
              ],
            ),
          ),
          if (narrow)
            PopupMenuButton<String>(
              icon: const Icon(Icons.menu, color: AppTheme.textPrimary),
              color: AppTheme.surface,
              onSelected: onNavigate,
              itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                const PopupMenuItem<String>(
                  value: 'projects',
                  child: Text('Projects'),
                ),
                const PopupMenuItem<String>(
                  value: 'skills',
                  child: Text('Skills'),
                ),
                const PopupMenuItem<String>(
                  value: 'experience',
                  child: Text('Experience'),
                ),
                const PopupMenuItem<String>(
                  value: 'contact',
                  child: Text('Contact'),
                ),
              ],
            )
          else
            Row(
              children: <Widget>[
                _link('Projects', 'projects'),
                _link('Skills', 'skills'),
                _link('Experience', 'experience'),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => onNavigate('contact'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 13,
                    ),
                  ),
                  child: const Text('Contact'),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
