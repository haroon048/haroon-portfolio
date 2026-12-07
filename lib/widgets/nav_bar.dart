import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class NavBar extends StatelessWidget {
  const NavBar({required this.onNavigate, super.key});

  final void Function(String section) onNavigate;

  @override
  Widget build(BuildContext context) {
    final bool narrow = MediaQuery.of(context).size.width < 760;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: const BoxDecoration(
        color: AppTheme.background,
        border: Border(bottom: BorderSide(color: AppTheme.surfaceLight)),
      ),
      child: Row(
        children: <Widget>[
          const CircleAvatar(
            backgroundColor: AppTheme.teal,
            radius: 20,
            child: Text(
              'H',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Muhammad Haroon',
              style: TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          if (narrow)
            PopupMenuButton<String>(
              icon: const Icon(Icons.menu, color: AppTheme.textPrimary),
              color: AppTheme.surface,
              onSelected: onNavigate,
              itemBuilder: (BuildContext context) {
                return <PopupMenuEntry<String>>[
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
                ];
              },
            )
          else
            Row(
              children: <Widget>[
                TextButton(
                  onPressed: () => onNavigate('projects'),
                  child: const Text('Projects'),
                ),
                TextButton(
                  onPressed: () => onNavigate('skills'),
                  child: const Text('Skills'),
                ),
                TextButton(
                  onPressed: () => onNavigate('experience'),
                  child: const Text('Experience'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => onNavigate('contact'),
                  child: const Text('Contact'),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
