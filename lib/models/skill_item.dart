class SkillItem {
  SkillItem({
    required this.name,
    required this.category,
    required this.level,
  });

  factory SkillItem.fromJson(Map<String, dynamic> json) {
    return SkillItem(
      name: json['name'] as String? ?? '',
      category: json['category'] as String? ?? '',
      level: (json['level'] as num? ?? 0).toInt(),
    );
  }

  final String name;
  final String category;
  final int level;

  SkillItem copyWith({String? name, String? category, int? level}) {
    return SkillItem(
      name: name ?? this.name,
      category: category ?? this.category,
      level: level ?? this.level,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'name': name,
      'category': category,
      'level': level,
    };
  }
}
