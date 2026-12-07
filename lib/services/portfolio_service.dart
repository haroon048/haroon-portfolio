import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/portfolio_data.dart';

class PortfolioService extends ChangeNotifier {
  PortfolioService() {
    _load();
  }

  static const String overrideKey = 'haroon_portfolio_override_v1';

  PortfolioData? _data;
  bool _loading = true;

  PortfolioData? get data => _data;
  bool get loading => _loading;

  Future<void> _load() async {
    final String source = await rootBundle.loadString(
      'assets/data/portfolio.json',
    );
    PortfolioData loaded = PortfolioData.fromJsonString(source);
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String? override = prefs.getString(overrideKey);
      if (override != null && override.isNotEmpty) {
        loaded = PortfolioData.fromJsonString(override);
      }
    } catch (_) {
      _data = loaded;
      _loading = false;
      notifyListeners();
      return;
    }
    _data = loaded;
    _loading = false;
    notifyListeners();
  }

  Future<void> refreshFromOverride() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? override = prefs.getString(overrideKey);
    if (override != null && override.isNotEmpty) {
      _data = PortfolioData.fromJsonString(override);
      notifyListeners();
    }
  }

  static String encodeOverride(PortfolioData data) {
    return jsonEncode(data.toJson());
  }
}
