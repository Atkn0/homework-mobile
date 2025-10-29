class Classroom {
  final String id;
  final String name;
  final int capacity;
  final String imageUrl;

  Classroom({
    required this.id,
    required this.name,
    required this.capacity,
    required this.imageUrl,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'capacity': capacity,
      'imageUrl': imageUrl,
    };
  }

  factory Classroom.fromJson(Map<String, dynamic> json) {
    return Classroom(
      id: json['id'] as String,
      name: json['name'] as String,
      capacity: json['capacity'] as int,
      imageUrl: json['imageUrl'] as String,
    );
  }

  @override
  String toString() {
    return 'Classroom(id: $id, name: $name, capacity: $capacity)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Classroom &&
        other.id == id &&
        other.name == name &&
        other.capacity == capacity &&
        other.imageUrl == imageUrl;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        capacity.hashCode ^
        imageUrl.hashCode;
  }
}

