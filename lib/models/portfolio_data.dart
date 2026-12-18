import 'dart:convert';

import 'experience_item.dart';
import 'profile_data.dart';
import 'project_item.dart';
import 'skill_item.dart';
import 'stat_item.dart';

class PortfolioData {
  PortfolioData({
    required this.profile,
    required this.stats,
    required this.skills,
    required this.projects,
    required this.experience,
    this.dataVersion = 1,
  });

  factory PortfolioData.fromJsonString(String source) {
    final Map<String, dynamic> json =
        jsonDecode(source) as Map<String, dynamic>;
    return PortfolioData.fromJson(json);
  }

  factory PortfolioData.fromJson(Map<String, dynamic> json) {
    return PortfolioData(
      profile: ProfileData.fromJson(
        json['profile'] as Map<String, dynamic>? ?? <String, dynamic>{},
      ),
      stats: (json['stats'] as List<dynamic>? ?? <dynamic>[])
          .map((dynamic e) => StatItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      skills: (json['skills'] as List<dynamic>? ?? <dynamic>[])
          .map((dynamic e) => SkillItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      projects: (json['projects'] as List<dynamic>? ?? <dynamic>[])
          .map((dynamic e) => ProjectItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      experience: (json['experience'] as List<dynamic>? ?? <dynamic>[])
          .map(
            (dynamic e) => ExperienceItem.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      dataVersion: (json['dataVersion'] as num?)?.toInt() ?? 1,
    );
  }

  final ProfileData profile;
  final List<StatItem> stats;
  final List<SkillItem> skills;
  final List<ProjectItem> projects;
  final List<ExperienceItem> experience;
  final int dataVersion;

  PortfolioData copyWith({
    ProfileData? profile,
    List<StatItem>? stats,
    List<SkillItem>? skills,
    List<ProjectItem>? projects,
    List<ExperienceItem>? experience,
    int? dataVersion,
  }) {
    return PortfolioData(
      profile: profile ?? this.profile,
      stats: stats ?? this.stats,
      skills: skills ?? this.skills,
      projects: projects ?? this.projects,
      experience: experience ?? this.experience,
      dataVersion: dataVersion ?? this.dataVersion,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'profile': profile.toJson(),
      'stats': stats.map((StatItem e) => e.toJson()).toList(),
      'skills': skills.map((SkillItem e) => e.toJson()).toList(),
      'projects': projects.map((ProjectItem e) => e.toJson()).toList(),
      'experience': experience.map((ExperienceItem e) => e.toJson()).toList(),
      'dataVersion': dataVersion,
    };
  }

  PortfolioData migratedWith(PortfolioData bundled) {
    if (dataVersion >= bundled.dataVersion) {
      return this;
    }
    final bool aboutClaimsMl =
        profile.about.contains('TensorFlow') ||
        profile.about.contains(' ML ') ||
        profile.about.contains(' AI ');
    return copyWith(
      profile: profile.copyWith(
        about: aboutClaimsMl
            ? bundled.profile.about
            : profile.about
                  .replaceAll(' at 93.87% accuracy', '')
                  .replaceAll('93.87% accuracy', '')
                  .replaceAll('  ', ' '),
      ),
      skills: bundled.skills,
      stats: bundled.stats,
      projects: bundled.projects,
      experience: bundled.experience,
      dataVersion: bundled.dataVersion,
    );
  }

  String toJsonString() {
    return const JsonEncoder.withIndent('  ').convert(toJson());
  }
}
