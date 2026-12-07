class ExperienceItem {
  ExperienceItem({
    required this.role,
    required this.place,
    required this.period,
    required this.description,
  });

  factory ExperienceItem.fromJson(Map<String, dynamic> json) {
    return ExperienceItem(
      role: json['role'] as String? ?? '',
      place: json['place'] as String? ?? '',
      period: json['period'] as String? ?? '',
      description: json['description'] as String? ?? '',
    );
  }

  final String role;
  final String place;
  final String period;
  final String description;

  ExperienceItem copyWith({
    String? role,
    String? place,
    String? period,
    String? description,
  }) {
    return ExperienceItem(
      role: role ?? this.role,
      place: place ?? this.place,
      period: period ?? this.period,
      description: description ?? this.description,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'role': role,
      'place': place,
      'period': period,
      'description': description,
    };
  }
}
