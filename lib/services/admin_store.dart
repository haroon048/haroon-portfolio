import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/experience_item.dart';
import '../models/portfolio_data.dart';
import '../models/profile_data.dart';
import '../models/project_item.dart';
import '../models/skill_item.dart';
import '../models/stat_item.dart';
import 'admin_auth_service.dart';
import 'portfolio_service.dart';

class AdminStore extends ChangeNotifier {
  AdminStore(this._auth) {
    _load();
  }

  final AdminAuthService _auth;

  PortfolioData? _data;
  bool _loading = true;
  String? _message;

  PortfolioData? get data => _data;
  bool get loading => _loading;
  String? get message => _message;

  bool _guard() {
    if (!_auth.authenticated) {
      _message = 'Pehle admin login karen — bina login ke koi change save nahi hota.';
      notifyListeners();
      return false;
    }
    return true;
  }

  Future<void> _load() async {
    final String source = await rootBundle.loadString(
      'assets/data/portfolio.json',
    );
    PortfolioData loaded = PortfolioData.fromJsonString(source);
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? override = prefs.getString(PortfolioService.overrideKey);
    if (override != null && override.isNotEmpty) {
      try {
        loaded = PortfolioData.fromJsonString(override);
      } catch (_) {}
    }
    _data = loaded;
    _loading = false;
    notifyListeners();
  }

  Future<void> _persist() async {
    if (_data == null) {
      return;
    }
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      PortfolioService.overrideKey,
      PortfolioService.encodeOverride(_data!),
    );
    notifyListeners();
  }

  Future<void> updateProfile(ProfileData profile) async {
    if (!_guard() || _data == null) {
      return;
    }
    _data = _data!.copyWith(profile: profile);
    await _persist();
    _message = 'Profile save ho gaya.';
  }

  Future<void> addProject(ProjectItem item) async {
    if (!_guard() || _data == null) {
      return;
    }
    _data = _data!.copyWith(
      projects: <ProjectItem>[..._data!.projects, item],
    );
    await _persist();
    _message = 'Project add ho gaya.';
  }

  Future<void> updateProject(int index, ProjectItem item) async {
    if (!_guard() || _data == null) {
      return;
    }
    final List<ProjectItem> items = List<ProjectItem>.from(_data!.projects);
    items[index] = item;
    _data = _data!.copyWith(projects: items);
    await _persist();
    _message = 'Project update ho gaya.';
  }

  Future<void> deleteProject(int index) async {
    if (!_guard() || _data == null) {
      return;
    }
    final List<ProjectItem> items = List<ProjectItem>.from(_data!.projects);
    items.removeAt(index);
    _data = _data!.copyWith(projects: items);
    await _persist();
    _message = 'Project delete ho gaya.';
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
    await _persist();
    _message = 'Skill add ho gayi.';
  }

  Future<void> updateSkill(int index, SkillItem item) async {
    if (!_guard() || _data == null) {
      return;
    }
    final List<SkillItem> items = List<SkillItem>.from(_data!.skills);
    items[index] = item;
    _data = _data!.copyWith(skills: items);
    await _persist();
    _message = 'Skill update ho gayi.';
  }

  Future<void> deleteSkill(int index) async {
    if (!_guard() || _data == null) {
      return;
    }
    final List<SkillItem> items = List<SkillItem>.from(_data!.skills);
    items.removeAt(index);
    _data = _data!.copyWith(skills: items);
    await _persist();
    _message = 'Skill delete ho gayi.';
  }

  Future<void> addExperience(ExperienceItem item) async {
    if (!_guard() || _data == null) {
      return;
    }
    _data = _data!.copyWith(
      experience: <ExperienceItem>[..._data!.experience, item],
    );
    await _persist();
    _message = 'Experience add ho gaya.';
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
    await _persist();
    _message = 'Experience update ho gaya.';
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
    await _persist();
    _message = 'Experience delete ho gaya.';
  }

  Future<void> addStat(StatItem item) async {
    if (!_guard() || _data == null) {
      return;
    }
    _data = _data!.copyWith(stats: <StatItem>[..._data!.stats, item]);
    await _persist();
    _message = 'Stat add ho gaya.';
  }

  Future<void> updateStat(int index, StatItem item) async {
    if (!_guard() || _data == null) {
      return;
    }
    final List<StatItem> items = List<StatItem>.from(_data!.stats);
    items[index] = item;
    _data = _data!.copyWith(stats: items);
    await _persist();
    _message = 'Stat update ho gaya.';
  }

  Future<void> deleteStat(int index) async {
    if (!_guard() || _data == null) {
      return;
    }
    final List<StatItem> items = List<StatItem>.from(_data!.stats);
    items.removeAt(index);
    _data = _data!.copyWith(stats: items);
    await _persist();
    _message = 'Stat delete ho gaya.';
  }

  Future<void> resetToDefault() async {
    if (!_guard()) {
      return;
    }
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(PortfolioService.overrideKey);
    await _load();
    _message = 'Sab kuch original portfolio.json par wapas aa gaya.';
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
}
