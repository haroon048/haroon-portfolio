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
          .map(
            (dynamic e) => StatItem.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      skills: (json['skills'] as List<dynamic>? ?? <dynamic>[])
          .map(
            (dynamic e) => SkillItem.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      projects: (json['projects'] as List<dynamic>? ?? <dynamic>[])
          .map(
            (dynamic e) => ProjectItem.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      experience: (json['experience'] as List<dynamic>? ?? <dynamic>[])
          .map(
            (dynamic e) => ExperienceItem.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );
  }

  final ProfileData profile;
  final List<StatItem> stats;
  final List<SkillItem> skills;
  final List<ProjectItem> projects;
  final List<ExperienceItem> experience;

  PortfolioData copyWith({
    ProfileData? profile,
    List<StatItem>? stats,
    List<SkillItem>? skills,
    List<ProjectItem>? projects,
    List<ExperienceItem>? experience,
  }) {
    return PortfolioData(
      profile: profile ?? this.profile,
      stats: stats ?? this.stats,
      skills: skills ?? this.skills,
      projects: projects ?? this.projects,
      experience: experience ?? this.experience,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'profile': profile.toJson(),
      'stats': stats.map((StatItem e) => e.toJson()).toList(),
      'skills': skills.map((SkillItem e) => e.toJson()).toList(),
      'projects': projects.map((ProjectItem e) => e.toJson()).toList(),
      'experience': experience.map((ExperienceItem e) => e.toJson()).toList(),
    };
  }

  String toJsonString() {
    return const JsonEncoder.withIndent('  ').convert(toJson());
  }
}
