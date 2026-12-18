import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/portfolio_data.dart';
import '../services/portfolio_service.dart';
import '../theme/app_theme.dart';
import '../widgets/about_section.dart';
import '../widgets/contact_section.dart';
import '../widgets/experience_section.dart';
import '../widgets/hero_section.dart';
import '../widgets/nav_bar.dart';
import '../widgets/projects_section.dart';
import '../widgets/services_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/stats_section.dart';

class PortfolioHomeScreen extends StatefulWidget {
  const PortfolioHomeScreen({super.key});

  @override
  State<PortfolioHomeScreen> createState() => _PortfolioHomeScreenState();
}

class _PortfolioHomeScreenState extends State<PortfolioHomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _experienceKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _navigate(String section) {
    if (section == 'home') {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeInOutCubic,
      );
      return;
    }
    final GlobalKey? key = switch (section) {
      'projects' => _projectsKey,
      'about' => _aboutKey,
      'skills' => _skillsKey,
      'experience' => _experienceKey,
      'contact' => _contactKey,
      _ => null,
    };
    final BuildContext? target = key?.currentContext;
    if (target != null) {
      Scrollable.ensureVisible(
        target,
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final PortfolioService service = context.watch<PortfolioService>();
    if (service.loading || service.data == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: AppTheme.accent)),
      );
    }
    final PortfolioData data = service.data!;
    final double width = MediaQuery.of(context).size.width;
    final double horizontal = width > 1280
        ? (width - 1180) / 2
        : (width > 760 ? 48 : 20);
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Column(
        children: <Widget>[
          NavBar(onNavigate: _navigate),
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: horizontal),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        Container(
                          key: _homeKey,
                          child: HeroSection(
                            profile: data.profile,
                            onNavigate: _navigate,
                          ),
                        ),
                        const SizedBox(height: 56),
                        StatsSection(stats: data.stats),
                        const SizedBox(height: 96),
                        Container(
                          key: _projectsKey,
                          child: ProjectsSection(projects: data.projects),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 96),
                  const ServicesSection(),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: horizontal),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        const SizedBox(height: 96),
                        Container(
                          key: _aboutKey,
                          child: AboutSection(profile: data.profile),
                        ),
                        const SizedBox(height: 96),
                        Container(
                          key: _skillsKey,
                          child: SkillsSection(skills: data.skills),
                        ),
                        const SizedBox(height: 96),
                        Container(
                          key: _experienceKey,
                          child: ExperienceSection(experience: data.experience),
                        ),
                        const SizedBox(height: 96),
                        Container(
                          key: _contactKey,
                          child: ContactSection(profile: data.profile),
                        ),
                        const SizedBox(height: 64),
                        const Divider(color: AppTheme.border),
                        const SizedBox(height: 24),
                        const Center(
                          child: Text(
                            '© Muhammad Haroon — Flutter Developer',
                            style: TextStyle(color: AppTheme.textMuted),
                          ),
                        ),
                        const SizedBox(height: 36),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
