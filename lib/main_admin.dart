import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

import 'admin/admin_auth_screen.dart';
import 'admin/admin_panel_screen.dart';
import 'services/admin_auth_service.dart';
import 'services/admin_store.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (_) {}
  runApp(const HaroonAdminApp());
}

class HaroonAdminApp extends StatelessWidget {
  const HaroonAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AdminAuthService>(
          create: (_) => AdminAuthService(),
        ),
        ChangeNotifierProxyProvider<AdminAuthService, AdminStore>(
          create: (BuildContext context) =>
              AdminStore(context.read<AdminAuthService>()),
          update: (
            BuildContext context,
            AdminAuthService auth,
            AdminStore? previous,
          ) => previous ?? AdminStore(auth),
        ),
      ],
      child: MaterialApp(
        title: 'Haroon Portfolio — Admin',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme,
        home: const AdminHome(),
      ),
    );
  }
}

class AdminHome extends StatelessWidget {
  const AdminHome({super.key});

  @override
  Widget build(BuildContext context) {
    final AdminAuthService auth = context.watch<AdminAuthService>();
    if (!auth.ready) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: AppTheme.accent)),
      );
    }
    if (!auth.authenticated) {
      return const AdminAuthScreen();
    }
    return const AdminPanelScreen();
  }
}
