class Instructor {
  final String name;
  final String title;
  final String phone;
  final String email;
  final String course;

  Instructor({
    required this.name,
    required this.title,
    required this.phone,
    required this.email,
    required this.course,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'title': title,
      'phone': phone,
      'email': email,
      'course': course,
    };
  }

  factory Instructor.fromJson(Map<String, dynamic> json) {
    return Instructor(
      name: json['name'] as String,
      title: json['title'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String,
      course: json['course'] as String,
    );
  }

  Instructor copyWith({
    String? name,
    String? title,
    String? phone,
    String? email,
    String? course,
  }) {
    return Instructor(
      name: name ?? this.name,
      title: title ?? this.title,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      course: course ?? this.course,
    );
  }

  @override
  String toString() {
    return 'Instructor(name: $name, title: $title, course: $course)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Instructor &&
        other.name == name &&
        other.title == title &&
        other.phone == phone &&
        other.email == email &&
        other.course == course;
  }

  @override
  int get hashCode {
    return name.hashCode ^
        title.hashCode ^
        phone.hashCode ^
        email.hashCode ^
        course.hashCode;
  }
}

