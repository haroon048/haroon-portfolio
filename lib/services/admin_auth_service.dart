import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AdminAuthService extends ChangeNotifier {
  AdminAuthService() {
    _init();
  }

  static const String passwordHashKey = 'haroon_admin_password_hash_v1';
  static const String sessionKey = 'haroon_admin_session_v1';
  static const Duration sessionDuration = Duration(days: 7);

  bool _hasPassword = false;
  bool _authenticated = false;
  bool _ready = false;
  String? _error;

  bool get hasPassword => _hasPassword;
  bool get authenticated => _authenticated;
  bool get ready => _ready;
  String? get error => _error;

  String _hashPassword(String password) {
    final List<int> bytes = utf8.encode('haroon-portfolio-admin::$password');
    return sha256.convert(bytes).toString();
  }

  String _newSessionToken() {
    final Random random = Random.secure();
    final List<int> bytes = List<int>.generate(32, (_) => random.nextInt(256));
    return base64Url.encode(bytes);
  }

  Future<void> _init() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    _hasPassword = prefs.getString(passwordHashKey) != null;
    final String? session = prefs.getString(sessionKey);
    if (session != null) {
      try {
        final Map<String, dynamic> saved =
            jsonDecode(session) as Map<String, dynamic>;
        final int expiry = saved['expiry'] as int? ?? 0;
        if (DateTime.now().millisecondsSinceEpoch < expiry) {
          _authenticated = true;
        } else {
          await prefs.remove(sessionKey);
        }
      } catch (_) {
        await prefs.remove(sessionKey);
      }
    }
    _ready = true;
    notifyListeners();
  }

  Future<bool> setupPassword(String password, String confirm) async {
    _error = null;
    if (password.length < 8) {
      _error = 'Password kam az kam 8 characters ka hona chahiye.';
      notifyListeners();
      return false;
    }
    if (password != confirm) {
      _error = 'Dono password aik jaise nahi hain.';
      notifyListeners();
      return false;
    }
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(passwordHashKey, _hashPassword(password));
    await _saveSession(prefs);
    _hasPassword = true;
    _authenticated = true;
    notifyListeners();
    return true;
  }

  Future<bool> login(String password) async {
    _error = null;
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? stored = prefs.getString(passwordHashKey);
    if (stored == null) {
      _error = 'Pehle password set karen.';
      notifyListeners();
      return false;
    }
    if (_hashPassword(password) != stored) {
      _error = 'Ghalat password. Dobara koshish karen.';
      notifyListeners();
      return false;
    }
    await _saveSession(prefs);
    _authenticated = true;
    notifyListeners();
    return true;
  }

  Future<void> _saveSession(SharedPreferences prefs) async {
    final Map<String, dynamic> session = <String, dynamic>{
      'token': _newSessionToken(),
      'expiry': DateTime.now()
          .add(sessionDuration)
          .millisecondsSinceEpoch,
    };
    await prefs.setString(sessionKey, jsonEncode(session));
  }

  Future<bool> changePassword(
    String current,
    String next,
    String confirm,
  ) async {
    _error = null;
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? stored = prefs.getString(passwordHashKey);
    if (stored == null || _hashPassword(current) != stored) {
      _error = 'Maujooda password ghalat hai.';
      notifyListeners();
      return false;
    }
    if (next.length < 8) {
      _error = 'Naya password kam az kam 8 characters ka hona chahiye.';
      notifyListeners();
      return false;
    }
    if (next != confirm) {
      _error = 'Naya password aur confirm password aik jaise nahi hain.';
      notifyListeners();
      return false;
    }
    await prefs.setString(passwordHashKey, _hashPassword(next));
    notifyListeners();
    return true;
  }

  Future<void> logout() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(sessionKey);
    _authenticated = false;
    _error = null;
    notifyListeners();
  }
}
