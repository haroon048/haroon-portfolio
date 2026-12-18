import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:haroon_portfolio/models/portfolio_data.dart';
import 'package:haroon_portfolio/models/project_item.dart';
import 'package:haroon_portfolio/screens/portfolio_home_screen.dart';
import 'package:haroon_portfolio/services/portfolio_service.dart';
import 'package:haroon_portfolio/theme/app_theme.dart';
import 'package:haroon_portfolio/widgets/hover_lift.dart';
import 'package:haroon_portfolio/widgets/project_card.dart';
import 'package:haroon_portfolio/widgets/reveal_on_scroll.dart';
import 'package:haroon_portfolio/widgets/service_card.dart';
import 'package:provider/provider.dart';

void main() {
  test('Bundled data has exactly the seven featured projects', () {
    final String source = File('assets/data/portfolio.json').readAsStringSync();
    final PortfolioData data = PortfolioData.fromJsonString(source);
    expect(data.dataVersion, 5);
    expect(
      data.projects.map((ProjectItem project) => project.title).toList(),
      <String>[
        'TOMATODOC',
        'ShopNest',
        'LUXORA',
        'FieldProof',
        'Expense Tracker',
        'Sparkplate',
        'ReNan',
      ],
    );
    expect(data.stats.length, 3);
    expect(data.stats.map((stat) => stat.label).toList(), <String>[
      'Featured projects',
      'Disease classes detected',
      'LUXORA app screens',
    ]);
    expect(data.profile.about, isNot(contains('93.87')));
    expect(data.profile.about, isNot(contains('TensorFlow')));
    expect(
      data.skills.map((skill) => skill.name).join(' '),
      isNot(contains('TensorFlow')),
    );
    expect(
      data.skills.map((skill) => skill.category).join(' '),
      isNot(contains('AI & ML')),
    );
    expect(
      data.experience.map((item) => item.description).join(' '),
      isNot(contains('TensorFlow')),
    );
    expect(data.experience.first.role, 'Flutter Developer Intern');
    expect(
      data.experience.first.place,
      'Dot Sinc, Rahim Yar Khan — Onsite Internship',
    );
    expect(data.experience.first.period, 'Oct 2026 – Present');
    expect(
      data.experience.first.description,
      contains('Provider state management'),
    );
    expect(
      data.experience.first.description,
      contains('Firebase Authentication'),
    );
    expect(
      data.experience.first.description,
      contains('testing on real devices'),
    );
    expect(
      data.experience.map((item) => item.description).join(' '),
      isNot(contains('93.87')),
    );
    expect(data.projects.first.description, contains('93.87% accuracy'));
    expect(
      data.projects.skip(1).map((project) => project.description).join(' '),
      isNot(contains('93.87')),
    );
    expect(data.stats.first.value, 7);
    expect(
      data.stats.map((stat) => stat.label).join(' '),
      isNot(contains('Quickqo')),
    );
    expect(data.projects[5].image, isEmpty);
    expect(data.projects[5].liveUrl, isEmpty);
    expect(data.projects[6].image, isEmpty);
    expect(data.projects[6].liveUrl, isEmpty);
    expect(data.profile.name, 'Muhammad Haroon');
  });

  test('Old live data migrates projects and stats, keeps profile', () {
    const String oldSource =
        '{"dataVersion":4,"profile":{"name":"Edited Name","role":"Flutter Developer","tagline":"t","about":"Detects diseases at 93.87% accuracy.","location":"Sadiqabad","email":"e","phone":"p","github":"g","linkedin":"l","availability":"Open","photo":""},"stats":[{"value":93.87,"label":"TOMATODOC model accuracy","suffix":"%"}],"skills":[{"category":"AI & ML","level":80,"name":"TensorFlow · ML Integration"}],"projects":[{"title":"Quickqo","description":"d","tech":[],"featured":true,"image":"","image2":"","imageLabel":"","liveUrl":""}],"experience":[]}';
    final String bundledSource = File('assets/data/portfolio.json')
        .readAsStringSync();
    final PortfolioData migrated = PortfolioData.fromJsonString(oldSource)
        .migratedWith(PortfolioData.fromJsonString(bundledSource));
    expect(migrated.dataVersion, 5);
    expect(migrated.profile.about, isNot(contains('93.87')));
    expect(
      migrated.skills.map((skill) => skill.name).join(' '),
      isNot(contains('TensorFlow')),
    );
    expect(migrated.experience.first.role, 'Flutter Developer Intern');
    expect(migrated.experience.first.place, contains('Dot Sinc'));
    expect(migrated.stats.length, 3);
    expect(migrated.profile.name, 'Edited Name');
    expect(migrated.projects.length, 7);
    expect(migrated.projects[1].title, 'ShopNest');
    expect(migrated.stats.first.value, 7);
    expect(migrated.projects[5].title, 'Sparkplate');
    expect(migrated.projects[6].title, 'ReNan');
  });

  testWidgets('Home renders bundled hero and projects visibly', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final String source = File('assets/data/portfolio.json').readAsStringSync();
    await tester.pumpWidget(
      ChangeNotifierProvider<PortfolioService>(
        create: (_) => PortfolioService(
          remoteStream: const Stream<Map<String, dynamic>?>.empty(),
          loadBundled: () async => source,
        ),
        child: MaterialApp(
          theme: AppTheme.theme,
          home: const PortfolioHomeScreen(),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 1000));
    expect(tester.takeException(), isNull);
    expect(find.text('Muhammad Haroon'), findsWidgets);
    expect(find.text('Flutter Developer'), findsWidgets);
    expect(find.text('Portfolio.'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Portfolio'), findsWidgets);
    expect(find.text('About'), findsOneWidget);
    expect(find.text('Skills'), findsWidgets);
    expect(find.text('Experience'), findsWidgets);
    expect(find.text('Contact'), findsWidgets);
    expect(find.text("Hi, I'm"), findsOneWidget);
    expect(find.text('Download CV'), findsOneWidget);
    expect(find.text('Featured projects'), findsNothing);
    expect(find.text('Disease classes detected'), findsNothing);
    expect(find.text('LUXORA app screens'), findsNothing);
    expect(find.byType(RevealOnScroll), findsWidgets);
    expect(find.byType(HoverLift), findsWidgets);
    expect(find.text('93.87%'), findsNothing);
    expect(find.text('TOMATODOC accuracy'), findsNothing);
    final Finder heroName = find.text('Muhammad Haroon').first;
    expect(tester.getRect(heroName).top, lessThan(900));
    final Finder heroFade = find.ancestor(
      of: heroName,
      matching: find.byType(FadeTransition),
    );
    expect(heroFade, findsWidgets);
    expect((tester.widget<FadeTransition>(heroFade.first)).opacity.value, 1);
    await tester.scrollUntilVisible(
      find.text('My Portfolio'),
      600,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pump(const Duration(milliseconds: 700));
    await tester.pump(const Duration(milliseconds: 1000));
    expect(tester.takeException(), isNull);
    expect(find.text('My Portfolio'), findsOneWidget);
    final Finder projectReveal = find.ancestor(
      of: find.byType(ProjectCard).first,
      matching: find.byType(RevealOnScroll),
    );
    expect(projectReveal, findsWidgets);
    final Finder projectOpacity = find.ancestor(
      of: find.byType(ProjectCard).first,
      matching: find.byType(Opacity),
    );
    expect(
      tester
          .widgetList<Opacity>(projectOpacity)
          .any((Opacity opacity) => opacity.opacity == 1),
      isTrue,
    );
    final TestGesture hover = await tester.createGesture(
      kind: PointerDeviceKind.mouse,
    );
    await hover.addPointer(
      location: tester.getCenter(find.byType(ProjectCard).first),
    );
    await hover.moveTo(tester.getCenter(find.byType(ProjectCard).first));
    await tester.pump(const Duration(milliseconds: 500));
    final Finder coverScale = find.descendant(
      of: find.byType(ProjectCard).first,
      matching: find.byType(AnimatedScale),
    );
    expect(coverScale, findsWidgets);
    expect(
      tester.widget<AnimatedScale>(coverScale.first).scale,
      greaterThan(1.05),
    );
    await hover.removePointer();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('TOMATODOC'), findsWidgets);
    expect(find.text('ShopNest'), findsWidgets);
    expect(find.text('Sparkplate'), findsWidgets);
    expect(find.text('ReNan'), findsWidgets);
    await tester.scrollUntilVisible(
      find.text('My Services'),
      600,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pump(const Duration(milliseconds: 700));
    await tester.pump(const Duration(milliseconds: 1000));
    expect(tester.takeException(), isNull);
    expect(find.text('Flutter App Development'), findsOneWidget);
    expect(find.text('Firebase & Backend'), findsOneWidget);
    expect(find.text('UI Design'), findsOneWidget);
    expect(find.text('Bug Fixing'), findsOneWidget);
    final TestGesture serviceHover = await tester.createGesture(
      kind: PointerDeviceKind.mouse,
    );
    await serviceHover.addPointer(
      location: tester.getCenter(find.byType(ServiceCard).first),
    );
    await serviceHover.moveTo(tester.getCenter(find.byType(ServiceCard).first));
    await tester.pump(const Duration(milliseconds: 500));
    final Finder serviceContainer = find.descendant(
      of: find.byType(ServiceCard).first,
      matching: find.byType(AnimatedContainer),
    );
    expect(
      tester
          .widget<AnimatedContainer>(serviceContainer.first)
          .transform!
          .getTranslation()
          .y,
      closeTo(-10, 0.01),
    );
    await serviceHover.removePointer();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.scrollUntilVisible(
      find.text('My Experience'),
      600,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pump(const Duration(milliseconds: 700));
    await tester.pump(const Duration(milliseconds: 1000));
    expect(tester.takeException(), isNull);
    expect(find.textContaining('Dot Sinc'), findsWidgets);
    await tester.pump(const Duration(seconds: 5));
    expect(tester.takeException(), isNull);
  });
}
