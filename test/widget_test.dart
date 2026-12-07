import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:haroon_portfolio/models/portfolio_data.dart';
import 'package:haroon_portfolio/models/project_item.dart';

void main() {
  test('Bundled data has exactly the five featured projects', () {
    final String source = File('assets/data/portfolio.json').readAsStringSync();
    final PortfolioData data = PortfolioData.fromJsonString(source);
    expect(data.dataVersion, 2);
    expect(
      data.projects.map((ProjectItem project) => project.title).toList(),
      <String>[
        'TOMATODOC',
        'ShopNest',
        'LUXORA',
        'FieldProof',
        'Expense Tracker',
      ],
    );
    expect(data.stats.length, 4);
    expect(data.stats.first.value, 5);
    expect(
      data.stats.map((stat) => stat.label).join(' '),
      isNot(contains('Quickqo')),
    );
    expect(data.profile.name, 'Muhammad Haroon');
  });

  test('Old live data migrates projects and stats, keeps profile', () {
    const String oldSource =
        '{"dataVersion":1,"profile":{"name":"Edited Name","role":"Flutter Developer","tagline":"t","about":"a","location":"Sadiqabad","email":"e","phone":"p","github":"g","linkedin":"l","availability":"Open","photo":""},"stats":[{"value":37,"label":"Online tools live on Quickqo","suffix":""}],"skills":[],"projects":[{"title":"Quickqo","description":"d","tech":[],"featured":true,"image":"","image2":"","imageLabel":"","liveUrl":""}],"experience":[]}';
    final String bundledSource = File('assets/data/portfolio.json')
        .readAsStringSync();
    final PortfolioData migrated = PortfolioData.fromJsonString(oldSource)
        .migratedWith(PortfolioData.fromJsonString(bundledSource));
    expect(migrated.dataVersion, 2);
    expect(migrated.profile.name, 'Edited Name');
    expect(migrated.projects.length, 5);
    expect(migrated.projects[1].title, 'ShopNest');
    expect(migrated.stats.first.value, 5);
  });
}
