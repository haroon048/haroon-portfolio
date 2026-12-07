import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/portfolio_data.dart';
import '../services/portfolio_service.dart';
import '../theme/app_theme.dart';
import '../widgets/contact_section.dart';
import '../widgets/experience_section.dart';
import '../widgets/hero_section.dart';
import '../widgets/nav_bar.dart';
import '../widgets/projects_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/stats_section.dart';

class PortfolioHomeScreen extends StatefulWidget {
  const PortfolioHomeScreen({super.key});

  @override
  State<PortfolioHomeScreen> createState() => _PortfolioHomeScreenState();
}

class _PortfolioHomeScreenState extends State<PortfolioHomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _experienceKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _navigate(String section) {
    final GlobalKey? key = switch (section) {
      'projects' => _projectsKey,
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

  Widget _glow(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: <Color>[color, Colors.transparent]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final PortfolioService service = context.watch<PortfolioService>();
    if (service.loading || service.data == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: AppTheme.tealLight),
        ),
      );
    }
    final PortfolioData data = service.data!;
    final double width = MediaQuery.of(context).size.width;
    final double horizontal = width > 1240 ? (width - 1180) / 2 : 20;
    return Scaffold(
      body: Stack(
        children: <Widget>[
          Positioned.fill(
            child: DecoratedBox(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: <Color>[
                    Color(0xFF060B18),
                    Color(0xFF081426),
                    Color(0xFF060B18),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),
          Positioned(
            left: -160,
            top: 120,
            child: _glow(const Color(0x242DD4BF), 420),
          ),
          Positioned(
            right: -180,
            top: 620,
            child: _glow(const Color(0x1F38BDF8), 460),
          ),
          Positioned(
            left: -140,
            bottom: 240,
            child: _glow(const Color(0x1A818CF8), 420),
          ),
          Column(
            children: <Widget>[
              NavBar(onNavigate: _navigate),
              Expanded(
                child: SingleChildScrollView(
                  controller: _scrollController,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      horizontal,
                      34,
                      horizontal,
                      44,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        HeroSection(
                          profile: data.profile,
                          onNavigate: _navigate,
                        ),
                        const SizedBox(height: 26),
                        StatsSection(stats: data.stats),
                        const SizedBox(height: 88),
                        Container(
                          key: _projectsKey,
                          child: ProjectsSection(projects: data.projects),
                        ),
                        const SizedBox(height: 88),
                        Container(
                          key: _skillsKey,
                          child: SkillsSection(skills: data.skills),
                        ),
                        const SizedBox(height: 88),
                        Container(
                          key: _experienceKey,
                          child: ExperienceSection(experience: data.experience),
                        ),
                        const SizedBox(height: 88),
                        Container(
                          key: _contactKey,
                          child: ContactSection(profile: data.profile),
                        ),
                        const SizedBox(height: 42),
                        const Divider(color: AppTheme.border),
                        const SizedBox(height: 20),
                        const Center(
                          child: Text(
                            '© Muhammad Haroon — Flutter Developer',
                            style: TextStyle(color: AppTheme.textMuted),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
