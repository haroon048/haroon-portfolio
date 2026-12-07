import 'dart:async';
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../models/portfolio_data.dart';

class PortfolioService extends ChangeNotifier {
  PortfolioService({
    Stream<Map<String, dynamic>?>? remoteStream,
    Future<String> Function()? loadBundled,
  }) : _loadBundled = loadBundled ?? _defaultLoadBundled {
    _load(remoteStream);
  }

  final Future<String> Function() _loadBundled;
  StreamSubscription<Map<String, dynamic>?>? _subscription;
  PortfolioData? _data;
  PortfolioData? _bundled;
  bool _loading = true;
  bool _live = false;

  PortfolioData? get data => _data;
  bool get loading => _loading;
  bool get live => _live;

  static Future<String> _defaultLoadBundled() {
    return rootBundle.loadString('assets/data/portfolio.json');
  }

  static Stream<Map<String, dynamic>?>? _defaultRemoteStream() {
    try {
      return FirebaseFirestore.instance
          .collection('portfolio')
          .doc('main')
          .snapshots()
          .map((DocumentSnapshot<Map<String, dynamic>> snapshot) {
            return snapshot.data();
          });
    } catch (_) {
      return null;
    }
  }

  Future<void> _load(Stream<Map<String, dynamic>?>? remoteStream) async {
    try {
      final String source = await _loadBundled();
      _bundled = PortfolioData.fromJsonString(source);
      _data = _bundled;
    } catch (_) {
      _data = null;
    }
    _loading = false;
    notifyListeners();
    final Stream<Map<String, dynamic>?>? stream =
        remoteStream ?? _defaultRemoteStream();
    if (stream == null) {
      return;
    }
    _subscription = stream.listen(
      (Map<String, dynamic>? remote) {
        if (remote == null || remote.isEmpty) {
          _live = false;
          _data = _bundled;
          notifyListeners();
          return;
        }
        try {
          final Map<String, dynamic> normalized =
              jsonDecode(jsonEncode(remote)) as Map<String, dynamic>;
          final PortfolioData remoteData = PortfolioData.fromJson(normalized);
          _data = _bundled == null
              ? remoteData
              : remoteData.migratedWith(_bundled!);
          _live = true;
        } catch (_) {
          _live = false;
          _data = _bundled;
        }
        notifyListeners();
      },
      onError: (Object error) {
        _live = false;
        _data = _bundled;
        notifyListeners();
      },
    );
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
