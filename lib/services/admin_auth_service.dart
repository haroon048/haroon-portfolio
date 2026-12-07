import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

typedef AdminAuthAction = Future<void> Function(String email, String password);
typedef AdminChangePasswordAction = Future<void> Function(
  String current,
  String next,
);

class AdminAuthService extends ChangeNotifier {
  AdminAuthService({
    Stream<String?>? authState,
    this._signInAction,
    this._createAction,
    this._changePasswordAction,
    this._signOutAction,
  }) {
    _init(authState);
  }

  static const String adminEmail = 'haroonshahid0077@gmail.com';

  final AdminAuthAction? _signInAction;
  final AdminAuthAction? _createAction;
  final AdminChangePasswordAction? _changePasswordAction;
  final Future<void> Function()? _signOutAction;
  StreamSubscription<String?>? _subscription;
  bool _authenticated = false;
  bool _ready = false;
  String? _error;

  bool get authenticated => _authenticated;
  bool get ready => _ready;
  String? get error => _error;
  String get email => adminEmail;

  void _init(Stream<String?>? authState) {
    Stream<String?>? stream = authState;
    if (stream == null) {
      try {
        stream = FirebaseAuth.instance.authStateChanges().map(
          (User? user) => user?.email,
        );
      } catch (_) {
        _ready = true;
        _error =
            'Firebase start nahi hua. Page refresh karke dobara koshish karen.';
        notifyListeners();
        return;
      }
    }
    _subscription = stream.listen(
      (String? signedInEmail) {
        _authenticated =
            signedInEmail?.toLowerCase() == adminEmail.toLowerCase();
        if (signedInEmail != null && !_authenticated) {
          _error = 'Ye admin sirf $adminEmail ke liye hai.';
        }
        _ready = true;
        notifyListeners();
      },
      onError: (Object error) {
        _authenticated = false;
        _ready = true;
        _error = 'Login check nahi ho saka. Dobara koshish karen.';
        notifyListeners();
      },
    );
  }

  String _friendlyError(Object error) {
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'email-already-in-use':
          return 'Account pehle se bana hai. Login karen.';
        case 'invalid-credential':
        case 'wrong-password':
        case 'user-not-found':
          return 'Ghalat password. Dobara koshish karen.';
        case 'weak-password':
          return 'Password kam az kam 8 characters ka hona chahiye.';
        case 'operation-not-allowed':
          return 'Firebase me Email/Password login on nahi hai.';
        case 'network-request-failed':
          return 'Internet connection check karke dobara koshish karen.';
        case 'too-many-requests':
          return 'Bohat zyada koshishen ho gayi hain. Kuch dair baad try karen.';
        default:
          return error.message ?? 'Login nahi ho saka. Dobara koshish karen.';
      }
    }
    return 'Login nahi ho saka. Dobara koshish karen.';
  }

  Future<bool> createAccount(String password, String confirm) async {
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
    try {
      if (_createAction != null) {
        await _createAction(adminEmail, password);
      } else {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: adminEmail,
          password: password,
        );
      }
      return true;
    } catch (error) {
      _error = _friendlyError(error);
      notifyListeners();
      return false;
    }
  }

  Future<bool> login(String password) async {
    _error = null;
    if (password.isEmpty) {
      _error = 'Password likhen.';
      notifyListeners();
      return false;
    }
    try {
      if (_signInAction != null) {
        await _signInAction(adminEmail, password);
      } else {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: adminEmail,
          password: password,
        );
      }
      return true;
    } catch (error) {
      _error = _friendlyError(error);
      notifyListeners();
      return false;
    }
  }

  Future<bool> changePassword(
    String current,
    String next,
    String confirm,
  ) async {
    _error = null;
    if (!_authenticated) {
      _error = 'Pehle admin login karen.';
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
    try {
      if (_changePasswordAction != null) {
        await _changePasswordAction(current, next);
      } else {
        final User? user = FirebaseAuth.instance.currentUser;
        if (user == null) {
          _error = 'Pehle admin login karen.';
          notifyListeners();
          return false;
        }
        final AuthCredential credential = EmailAuthProvider.credential(
          email: adminEmail,
          password: current,
        );
        await user.reauthenticateWithCredential(credential);
        await user.updatePassword(next);
      }
      notifyListeners();
      return true;
    } catch (error) {
      _error = _friendlyError(error);
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    try {
      if (_signOutAction != null) {
        await _signOutAction();
      } else {
        await FirebaseAuth.instance.signOut();
      }
    } catch (_) {}
    _authenticated = false;
    _error = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
