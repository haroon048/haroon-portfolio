import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/admin_auth_service.dart';
import '../theme/app_theme.dart';
import 'experience_editor.dart';
import 'export_tab.dart';
import 'profile_editor.dart';
import 'projects_editor.dart';
import 'security_tab.dart';
import 'skills_editor.dart';
import 'stats_editor.dart';

class AdminPanelScreen extends StatelessWidget {
  const AdminPanelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AdminAuthService auth = context.read<AdminAuthService>();
    return DefaultTabController(
      length: 7,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppTheme.surface,
          title: const Text('Haroon Portfolio — Admin Panel'),
          actions: <Widget>[
            IconButton(
              tooltip: 'Log out',
              icon: const Icon(Icons.logout),
              onPressed: () => auth.logout(),
            ),
          ],
          bottom: const TabBar(
            isScrollable: true,
            indicatorColor: AppTheme.accent,
            tabs: <Widget>[
              Tab(text: 'Profile'),
              Tab(text: 'Projects'),
              Tab(text: 'Skills'),
              Tab(text: 'Experience'),
              Tab(text: 'Stats'),
              Tab(text: 'Security'),
              Tab(text: 'Export'),
            ],
          ),
        ),
        body: const TabBarView(
          children: <Widget>[
            ProfileEditor(),
            ProjectsEditor(),
            SkillsEditor(),
            ExperienceEditor(),
            StatsEditor(),
            SecurityTab(),
            ExportTab(),
          ],
        ),
      ),
    );
  }
}
