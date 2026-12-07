class ProjectItem {
  ProjectItem({
    required this.title,
    this.category = '',
    required this.description,
    required this.tech,
    required this.featured,
    required this.image,
    required this.image2,
    required this.imageLabel,
    required this.liveUrl,
  });

  factory ProjectItem.fromJson(Map<String, dynamic> json) {
    return ProjectItem(
      title: json['title'] as String? ?? '',
      category: json['category'] as String? ?? '',
      description: json['description'] as String? ?? '',
      tech: (json['tech'] as List<dynamic>? ?? <dynamic>[])
          .map((dynamic e) => e.toString())
          .toList(),
      featured: json['featured'] as bool? ?? false,
      image: json['image'] as String? ?? '',
      image2: json['image2'] as String? ?? '',
      imageLabel: json['imageLabel'] as String? ?? '',
      liveUrl: json['liveUrl'] as String? ?? '',
    );
  }

  final String title;
  final String category;
  final String description;
  final List<String> tech;
  final bool featured;
  final String image;
  final String image2;
  final String imageLabel;
  final String liveUrl;

  ProjectItem copyWith({
    String? title,
    String? category,
    String? description,
    List<String>? tech,
    bool? featured,
    String? image,
    String? image2,
    String? imageLabel,
    String? liveUrl,
  }) {
    return ProjectItem(
      title: title ?? this.title,
      category: category ?? this.category,
      description: description ?? this.description,
      tech: tech ?? this.tech,
      featured: featured ?? this.featured,
      image: image ?? this.image,
      image2: image2 ?? this.image2,
      imageLabel: imageLabel ?? this.imageLabel,
      liveUrl: liveUrl ?? this.liveUrl,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'title': title,
      'category': category,
      'description': description,
      'tech': tech,
      'featured': featured,
      'image': image,
      'image2': image2,
      'imageLabel': imageLabel,
      'liveUrl': liveUrl,
    };
  }
}
