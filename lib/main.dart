import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'screens/portfolio_home_screen.dart';
import 'services/portfolio_service.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const HaroonPortfolioApp());
}

class HaroonPortfolioApp extends StatelessWidget {
  const HaroonPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<PortfolioService>(
      create: (_) => PortfolioService(),
      child: MaterialApp(
        title: 'Muhammad Haroon — Flutter Developer',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme,
        home: const PortfolioHomeScreen(),
      ),
    );
  }
}
