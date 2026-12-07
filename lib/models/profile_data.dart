class ProfileData {
  ProfileData({
    required this.name,
    required this.role,
    required this.tagline,
    required this.about,
    required this.location,
    required this.email,
    required this.phone,
    required this.github,
    required this.linkedin,
    required this.availability,
    required this.photo,
  });

  factory ProfileData.fromJson(Map<String, dynamic> json) {
    return ProfileData(
      name: json['name'] as String? ?? '',
      role: json['role'] as String? ?? '',
      tagline: json['tagline'] as String? ?? '',
      about: json['about'] as String? ?? '',
      location: json['location'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      github: json['github'] as String? ?? '',
      linkedin: json['linkedin'] as String? ?? '',
      availability: json['availability'] as String? ?? '',
      photo: json['photo'] as String? ?? '',
    );
  }

  final String name;
  final String role;
  final String tagline;
  final String about;
  final String location;
  final String email;
  final String phone;
  final String github;
  final String linkedin;
  final String availability;
  final String photo;

  ProfileData copyWith({
    String? name,
    String? role,
    String? tagline,
    String? about,
    String? location,
    String? email,
    String? phone,
    String? github,
    String? linkedin,
    String? availability,
    String? photo,
  }) {
    return ProfileData(
      name: name ?? this.name,
      role: role ?? this.role,
      tagline: tagline ?? this.tagline,
      about: about ?? this.about,
      location: location ?? this.location,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      github: github ?? this.github,
      linkedin: linkedin ?? this.linkedin,
      availability: availability ?? this.availability,
      photo: photo ?? this.photo,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'name': name,
      'role': role,
      'tagline': tagline,
      'about': about,
      'location': location,
      'email': email,
      'phone': phone,
      'github': github,
      'linkedin': linkedin,
      'availability': availability,
      'photo': photo,
    };
  }
}
