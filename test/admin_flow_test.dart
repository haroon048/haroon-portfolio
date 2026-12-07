import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:haroon_portfolio/models/project_item.dart';
import 'package:haroon_portfolio/services/admin_auth_service.dart';
import 'package:haroon_portfolio/services/admin_store.dart';
import 'package:haroon_portfolio/services/portfolio_service.dart';

const String seedJson =
    '{"profile":{"name":"Muhammad Haroon","role":"Flutter Developer","tagline":"t","about":"a","location":"Sadiqabad","email":"e","phone":"p","github":"g","linkedin":"l","availability":"Open","photo":""},"stats":[],"skills":[],"projects":[{"title":"TOMATODOC","description":"d","tech":["Flutter"],"featured":true,"image":"","image2":"","imageLabel":"","liveUrl":""}],"experience":[]}';

Future<void> settle() async {
  await Future<void>.delayed(const Duration(milliseconds: 30));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'firebase admin flow with fake auth: create, login, change, logout',
    () async {
      final StreamController<String?> authState =
          StreamController<String?>.broadcast();
      String? storedPassword;
      final AdminAuthService auth = AdminAuthService(
        authState: authState.stream,
        createAction: (String email, String password) async {
          expect(email, AdminAuthService.adminEmail);
          if (storedPassword != null) {
            throw Exception('exists');
          }
          storedPassword = password;
          authState.add(email);
        },
        signInAction: (String email, String password) async {
          expect(email, AdminAuthService.adminEmail);
          if (password != storedPassword) {
            throw Exception('wrong');
          }
          authState.add(email);
        },
        changePasswordAction: (String current, String next) async {
          if (current != storedPassword) {
            throw Exception('wrong');
          }
          storedPassword = next;
        },
        signOutAction: () async {
          authState.add(null);
        },
      );
      authState.add(null);
      await settle();
      expect(auth.ready, isTrue);
      expect(auth.authenticated, isFalse);
      expect(await auth.createAccount('short', 'short'), isFalse);
      expect(await auth.createAccount('correct horse', 'different'), isFalse);
      expect(
        await auth.createAccount('correct horse', 'correct horse'),
        isTrue,
      );
      await settle();
      expect(auth.authenticated, isTrue);
      await auth.logout();
      await settle();
      expect(auth.authenticated, isFalse);
      expect(await auth.login('wrong password'), isFalse);
      expect(await auth.login('correct horse'), isTrue);
      await settle();
      expect(
        await auth.changePassword(
          'correct horse',
          'new password 1',
          'new password 1',
        ),
        isTrue,
      );
      await auth.logout();
      await settle();
      expect(await auth.login('correct horse'), isFalse);
      expect(await auth.login('new password 1'), isTrue);
      auth.dispose();
      await authState.close();
    },
  );

  test(
    'admin store refuses writes without login and seeds after login',
    () async {
      final StreamController<String?> authState =
          StreamController<String?>.broadcast();
      final StreamController<Map<String, dynamic>?> remote =
          StreamController<Map<String, dynamic>?>.broadcast();
      final List<Map<String, dynamic>> writes = <Map<String, dynamic>>[];
      final AdminAuthService auth = AdminAuthService(
        authState: authState.stream,
        createAction: (String email, String password) async {
          authState.add(email);
        },
        signInAction: (String email, String password) async {
          authState.add(email);
        },
        signOutAction: () async {
          authState.add(null);
        },
      );
      final AdminStore store = AdminStore(
        auth,
        remoteStream: remote.stream,
        remoteWriter: (Map<String, dynamic> data) async {
          writes.add(data);
        },
        loadBundled: () async => seedJson,
      );
      authState.add(null);
      await settle();
      remote.add(null);
      await settle();
      expect(store.data!.projects.length, 1);
      expect(writes, isEmpty);
      await store.addProject(
        ProjectItem(
          title: 'Hacker',
          description: 'x',
          tech: <String>[],
          featured: false,
          image: '',
          image2: '',
          imageLabel: '',
          liveUrl: '',
        ),
      );
      expect(store.data!.projects.length, 1);
      expect(writes, isEmpty);
      expect(
        await auth.createAccount('admin password', 'admin password'),
        isTrue,
      );
      await settle();
      expect(writes.length, 1);
      expect((writes.first['projects'] as List<dynamic>).length, 1);
      await store.addProject(
        ProjectItem(
          title: 'New Project',
          description: 'x',
          tech: <String>['Flutter'],
          featured: false,
          image: '',
          image2: '',
          imageLabel: '',
          liveUrl: '',
        ),
      );
      expect(store.data!.projects.length, 2);
      expect(writes.length, 2);
      await store.deleteProject(store.data!.projects.length - 1);
      expect(store.data!.projects.length, 1);
      expect(writes.length, 3);
      store.dispose();
      auth.dispose();
      await remote.close();
      await authState.close();
    },
  );

  test('portfolio streams live data and falls back to bundled data', () async {
    final StreamController<Map<String, dynamic>?> remote =
        StreamController<Map<String, dynamic>?>.broadcast();
    final PortfolioService service = PortfolioService(
      remoteStream: remote.stream,
      loadBundled: () async => seedJson,
    );
    await settle();
    expect(service.data!.projects.first.title, 'TOMATODOC');
    expect(service.live, isFalse);
    final Map<String, dynamic> live =
        jsonDecode(seedJson) as Map<String, dynamic>;
    (live['projects'] as List<dynamic>).first['title'] = 'Live Project';
    remote.add(live);
    await settle();
    expect(service.data!.projects.first.title, 'Live Project');
    expect(service.live, isTrue);
    remote.add(null);
    await settle();
    expect(service.data!.projects.first.title, 'TOMATODOC');
    expect(service.live, isFalse);
    service.dispose();
    await remote.close();
  });
}
