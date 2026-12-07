import 'package:flutter_test/flutter_test.dart';
import 'package:haroon_portfolio/models/project_item.dart';
import 'package:haroon_portfolio/services/admin_auth_service.dart';
import 'package:haroon_portfolio/services/admin_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<AdminAuthService> readyAuth() async {
  final AdminAuthService auth = AdminAuthService();
  while (!auth.ready) {
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
  return auth;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('admin password flow: setup, wrong login, login, change, logout',
      () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final AdminAuthService auth = await readyAuth();
    expect(auth.hasPassword, isFalse);
    expect(auth.authenticated, isFalse);
    expect(await auth.setupPassword('short', 'short'), isFalse);
    expect(await auth.setupPassword('correct horse', 'different'), isFalse);
    expect(
      await auth.setupPassword('correct horse', 'correct horse'),
      isTrue,
    );
    expect(auth.hasPassword, isTrue);
    expect(auth.authenticated, isTrue);
    await auth.logout();
    expect(auth.authenticated, isFalse);
    expect(await auth.login('wrong password'), isFalse);
    expect(auth.authenticated, isFalse);
    expect(await auth.login('correct horse'), isTrue);
    expect(
      await auth.changePassword(
        'correct horse',
        'new password 1',
        'new password 1',
      ),
      isTrue,
    );
    await auth.logout();
    expect(await auth.login('correct horse'), isFalse);
    expect(await auth.login('new password 1'), isTrue);
  });

  test('admin store refuses writes without login', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final AdminAuthService auth = await readyAuth();
    final AdminStore store = AdminStore(auth);
    while (store.loading) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    final int before = store.data!.projects.length;
    expect(before, 6);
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
    expect(store.data!.projects.length, before);
    expect(
      await auth.setupPassword('admin password', 'admin password'),
      isTrue,
    );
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
    expect(store.data!.projects.length, before + 1);
    await store.deleteProject(store.data!.projects.length - 1);
    expect(store.data!.projects.length, before);
  });
}
