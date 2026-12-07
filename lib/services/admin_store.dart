import 'dart:async';
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../models/experience_item.dart';
import '../models/portfolio_data.dart';
import '../models/profile_data.dart';
import '../models/project_item.dart';
import '../models/skill_item.dart';
import '../models/stat_item.dart';
import 'admin_auth_service.dart';

typedef PortfolioWriter = Future<void> Function(Map<String, dynamic> data);

class AdminStore extends ChangeNotifier {
  AdminStore(
    this._auth, {
    Stream<Map<String, dynamic>?>? remoteStream,
    this._remoteWriter,
    Future<String> Function()? loadBundled,
  }) : _loadBundled = loadBundled ?? _defaultLoadBundled {
    _auth.addListener(_onAuthChanged);
    _load(remoteStream);
  }

  final AdminAuthService _auth;
  final PortfolioWriter? _remoteWriter;
  final Future<String> Function() _loadBundled;
  StreamSubscription<Map<String, dynamic>?>? _subscription;
  PortfolioData? _data;
  PortfolioData? _bundled;
  bool _loading = true;
  bool _remoteKnown = false;
  bool _remoteExists = false;
  bool _seeding = false;
  bool _needsMigration = false;
  bool _migrating = false;
  String? _message;

  PortfolioData? get data => _data;
  bool get loading => _loading;
  String? get message => _message;

  bool _guard() {
    if (!_auth.authenticated) {
      _message =
          'Pehle admin login karen — bina login ke koi change save nahi hota.';
      notifyListeners();
      return false;
    }
    return true;
  }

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

  Future<void> _writeRemote(Map<String, dynamic> data) async {
    if (_remoteWriter != null) {
      await _remoteWriter(data);
      return;
    }
    await FirebaseFirestore.instance
        .collection('portfolio')
        .doc('main')
        .set(data);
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
        _remoteKnown = true;
        _remoteExists = remote != null && remote.isNotEmpty;
        if (_remoteExists) {
          try {
            final Map<String, dynamic> normalized =
                jsonDecode(jsonEncode(remote)) as Map<String, dynamic>;
            final PortfolioData remoteData = PortfolioData.fromJson(normalized);
            _needsMigration =
                _bundled != null &&
                remoteData.dataVersion < _bundled!.dataVersion;
            _data = _bundled == null
                ? remoteData
                : remoteData.migratedWith(_bundled!);
            _migrateIfNeeded();
          } catch (_) {
            _message = 'Live data parha nahi ja saka.';
          }
        } else {
          _data = _bundled;
          _seedIfNeeded();
        }
        notifyListeners();
      },
      onError: (Object error) {
        _message = 'Live data load nahi hua. Firestore rules publish hain ya nahi, check karen.';
        notifyListeners();
      },
    );
  }

  void _onAuthChanged() {
    if (_auth.authenticated) {
      _seedIfNeeded();
      _migrateIfNeeded();
    }
  }

  Future<void> _migrateIfNeeded() async {
    if (!_auth.authenticated ||
        !_needsMigration ||
        _migrating ||
        _data == null) {
      return;
    }
    _migrating = true;
    try {
      await _writeRemote(_data!.toJson());
      _needsMigration = false;
      _message = 'Projects live update ho gaye hain.';
    } catch (_) {
      _message = 'Projects live update nahi hue. Firestore rules check karen.';
    } finally {
      _migrating = false;
      notifyListeners();
    }
  }

  Future<void> _seedIfNeeded() async {
    if (!_auth.authenticated ||
        !_remoteKnown ||
        _remoteExists ||
        _seeding ||
        _bundled == null) {
      return;
    }
    _seeding = true;
    try {
      await _writeRemote(_bundled!.toJson());
      _remoteExists = true;
      _data = _bundled;
      _message = 'Live portfolio data pehli dafa save ho gaya.';
    } catch (_) {
      _message = 'Live data save nahi hua. Firestore rules publish karke dobara login karen.';
    } finally {
      _seeding = false;
      notifyListeners();
    }
  }

  Future<bool> _persist() async {
    if (_data == null) {
      return false;
    }
    try {
      await _writeRemote(_data!.toJson());
      _remoteExists = true;
      notifyListeners();
      return true;
    } catch (_) {
      _message = 'Change live save nahi hua. Firestore rules publish hain ya nahi, check karke dobara koshish karen.';
      notifyListeners();
      return false;
    }
  }

  Future<void> updateProfile(ProfileData profile) async {
    if (!_guard() || _data == null) {
      return;
    }
    _data = _data!.copyWith(profile: profile);
    if (await _persist()) {
      _message = 'Profile save ho gaya.';
    }
  }

  Future<void> addProject(ProjectItem item) async {
    if (!_guard() || _data == null) {
      return;
    }
    _data = _data!.copyWith(projects: <ProjectItem>[..._data!.projects, item]);
    if (await _persist()) {
      _message = 'Project add ho gaya.';
    }
  }

  Future<void> updateProject(int index, ProjectItem item) async {
    if (!_guard() || _data == null) {
      return;
    }
    final List<ProjectItem> items = List<ProjectItem>.from(_data!.projects);
    items[index] = item;
    _data = _data!.copyWith(projects: items);
    if (await _persist()) {
      _message = 'Project update ho gaya.';
    }
  }

  Future<void> deleteProject(int index) async {
    if (!_guard() || _data == null) {
      return;
    }
    final List<ProjectItem> items = List<ProjectItem>.from(_data!.projects);
    items.removeAt(index);
    _data = _data!.copyWith(projects: items);
    if (await _persist()) {
      _message = 'Project delete ho gaya.';
    }
  }

  Future<void> moveProject(int index, int direction) async {
    if (!_guard() || _data == null) {
      return;
    }
    final int target = index + direction;
    if (target < 0 || target >= _data!.projects.length) {
      return;
    }
    final List<ProjectItem> items = List<ProjectItem>.from(_data!.projects);
    final ProjectItem moved = items.removeAt(index);
    items.insert(target, moved);
    _data = _data!.copyWith(projects: items);
    await _persist();
  }

  Future<void> addSkill(SkillItem item) async {
    if (!_guard() || _data == null) {
      return;
    }
    _data = _data!.copyWith(skills: <SkillItem>[..._data!.skills, item]);
    if (await _persist()) {
      _message = 'Skill add ho gayi.';
    }
  }

  Future<void> updateSkill(int index, SkillItem item) async {
    if (!_guard() || _data == null) {
      return;
    }
    final List<SkillItem> items = List<SkillItem>.from(_data!.skills);
    items[index] = item;
    _data = _data!.copyWith(skills: items);
    if (await _persist()) {
      _message = 'Skill update ho gayi.';
    }
  }

  Future<void> deleteSkill(int index) async {
    if (!_guard() || _data == null) {
      return;
    }
    final List<SkillItem> items = List<SkillItem>.from(_data!.skills);
    items.removeAt(index);
    _data = _data!.copyWith(skills: items);
    if (await _persist()) {
      _message = 'Skill delete ho gayi.';
    }
  }

  Future<void> addExperience(ExperienceItem item) async {
    if (!_guard() || _data == null) {
      return;
    }
    _data = _data!.copyWith(
      experience: <ExperienceItem>[..._data!.experience, item],
    );
    if (await _persist()) {
      _message = 'Experience add ho gaya.';
    }
  }

  Future<void> updateExperience(int index, ExperienceItem item) async {
    if (!_guard() || _data == null) {
      return;
    }
    final List<ExperienceItem> items = List<ExperienceItem>.from(
      _data!.experience,
    );
    items[index] = item;
    _data = _data!.copyWith(experience: items);
    if (await _persist()) {
      _message = 'Experience update ho gaya.';
    }
  }

  Future<void> deleteExperience(int index) async {
    if (!_guard() || _data == null) {
      return;
    }
    final List<ExperienceItem> items = List<ExperienceItem>.from(
      _data!.experience,
    );
    items.removeAt(index);
    _data = _data!.copyWith(experience: items);
    if (await _persist()) {
      _message = 'Experience delete ho gaya.';
    }
  }

  Future<void> addStat(StatItem item) async {
    if (!_guard() || _data == null) {
      return;
    }
    _data = _data!.copyWith(stats: <StatItem>[..._data!.stats, item]);
    if (await _persist()) {
      _message = 'Stat add ho gaya.';
    }
  }

  Future<void> updateStat(int index, StatItem item) async {
    if (!_guard() || _data == null) {
      return;
    }
    final List<StatItem> items = List<StatItem>.from(_data!.stats);
    items[index] = item;
    _data = _data!.copyWith(stats: items);
    if (await _persist()) {
      _message = 'Stat update ho gaya.';
    }
  }

  Future<void> deleteStat(int index) async {
    if (!_guard() || _data == null) {
      return;
    }
    final List<StatItem> items = List<StatItem>.from(_data!.stats);
    items.removeAt(index);
    _data = _data!.copyWith(stats: items);
    if (await _persist()) {
      _message = 'Stat delete ho gaya.';
    }
  }

  Future<void> resetToDefault() async {
    if (!_guard()) {
      return;
    }
    final String source = await _loadBundled();
    _bundled = PortfolioData.fromJsonString(source);
    _data = _bundled;
    if (await _persist()) {
      _message = 'Sab kuch original portfolio.json par wapas aa gaya aur live save ho gaya.';
    }
  }

  String exportJson() {
    if (_data == null) {
      return '';
    }
    return _data!.toJsonString();
  }

  static String exportFileName() {
    return 'portfolio.json';
  }

  static String encodeForDownload(String json) {
    return base64Encode(utf8.encode(json));
  }

  @override
  void dispose() {
    _auth.removeListener(_onAuthChanged);
    _subscription?.cancel();
    super.dispose();
  }
}
