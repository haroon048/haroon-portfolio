import 'package:flutter_test/flutter_test.dart';
import 'package:haroon_portfolio/models/portfolio_data.dart';

void main() {
  test('PortfolioData parses the bundled seed data', () {
    const String source =
        '{"profile":{"name":"Muhammad Haroon","role":"Flutter Developer","tagline":"t","about":"a","location":"Sadiqabad","email":"e","phone":"p","github":"g","linkedin":"l","availability":"Open","photo":""},"stats":[{"value":6,"label":"Apps","suffix":""}],"skills":[{"name":"Flutter","category":"Mobile Development","level":95}],"projects":[{"title":"TOMATODOC","description":"d","tech":["Flutter"],"featured":true,"image":"","image2":"","imageLabel":"","liveUrl":""}],"experience":[{"role":"Flutter Developer","place":"Independent","period":"Ongoing","description":"d"}]}';
    final PortfolioData data = PortfolioData.fromJsonString(source);
    expect(data.profile.name, 'Muhammad Haroon');
    expect(data.projects.length, 1);
    expect(data.projects.first.title, 'TOMATODOC');
    expect(data.skills.first.level, 95);
    expect(data.stats.first.value, 6);
    expect(data.experience.first.role, 'Flutter Developer');
  });
}
