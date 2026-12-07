import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:haroon_portfolio/models/portfolio_data.dart';
import 'package:haroon_portfolio/models/project_item.dart';
import 'package:haroon_portfolio/screens/portfolio_home_screen.dart';
import 'package:haroon_portfolio/services/portfolio_service.dart';
import 'package:haroon_portfolio/theme/app_theme.dart';
import 'package:provider/provider.dart';

void main() {
  test('Bundled data has exactly the seven featured projects', () {
    final String source = File('assets/data/portfolio.json').readAsStringSync();
    final PortfolioData data = PortfolioData.fromJsonString(source);
    expect(data.dataVersion, 3);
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
    expect(data.stats.length, 4);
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
        '{"dataVersion":2,"profile":{"name":"Edited Name","role":"Flutter Developer","tagline":"t","about":"a","location":"Sadiqabad","email":"e","phone":"p","github":"g","linkedin":"l","availability":"Open","photo":""},"stats":[{"value":37,"label":"Online tools live on Quickqo","suffix":""}],"skills":[],"projects":[{"title":"Quickqo","description":"d","tech":[],"featured":true,"image":"","image2":"","imageLabel":"","liveUrl":""}],"experience":[]}';
    final String bundledSource = File('assets/data/portfolio.json')
        .readAsStringSync();
    final PortfolioData migrated = PortfolioData.fromJsonString(oldSource)
        .migratedWith(PortfolioData.fromJsonString(bundledSource));
    expect(migrated.dataVersion, 3);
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
    await tester.pump(const Duration(milliseconds: 900));
    expect(tester.takeException(), isNull);
    expect(find.text('Muhammad Haroon'), findsWidgets);
    expect(find.text('Flutter Developer'), findsWidgets);
    final Finder heroName = find.text('Muhammad Haroon').last;
    expect(tester.getRect(heroName).top, lessThan(900));
    final Finder heroFade = find.ancestor(
      of: heroName,
      matching: find.byType(FadeTransition),
    );
    expect(heroFade, findsWidgets);
    expect((tester.widget<FadeTransition>(heroFade.first)).opacity.value, 1);
    await tester.drag(
      find.byType(SingleChildScrollView),
      const Offset(0, -900),
    );
    await tester.pump(const Duration(milliseconds: 900));
    expect(tester.takeException(), isNull);
    expect(find.text('TOMATODOC'), findsWidgets);
    expect(find.text('ShopNest'), findsWidgets);
  });
}
