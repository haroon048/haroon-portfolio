class StatItem {
  StatItem({
    required this.value,
    required this.label,
    required this.suffix,
    required this.decimals,
  });

  factory StatItem.fromJson(Map<String, dynamic> json) {
    return StatItem(
      value: (json['value'] as num? ?? 0).toDouble(),
      label: json['label'] as String? ?? '',
      suffix: json['suffix'] as String? ?? '',
      decimals: (json['decimals'] as num? ?? 0).toInt(),
    );
  }

  final double value;
  final String label;
  final String suffix;
  final int decimals;

  StatItem copyWith({
    double? value,
    String? label,
    String? suffix,
    int? decimals,
  }) {
    return StatItem(
      value: value ?? this.value,
      label: label ?? this.label,
      suffix: suffix ?? this.suffix,
      decimals: decimals ?? this.decimals,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = <String, dynamic>{
      'value': value,
      'label': label,
      'suffix': suffix,
    };
    if (decimals > 0) {
      json['decimals'] = decimals;
    }
    return json;
  }
}
