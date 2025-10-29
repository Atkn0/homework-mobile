class User {
  final String username;
  final String password;
  final String? displayName;

  User({
    required this.username,
    required this.password,
    this.displayName,
  });

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'password': password,
      'displayName': displayName,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      username: json['username'] as String,
      password: json['password'] as String,
      displayName: json['displayName'] as String?,
    );
  }

  User copyWith({
    String? username,
    String? password,
    String? displayName,
  }) {
    return User(
      username: username ?? this.username,
      password: password ?? this.password,
      displayName: displayName ?? this.displayName,
    );
  }

  @override
  String toString() {
    return 'User(username: $username, displayName: $displayName)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is User &&
        other.username == username &&
        other.password == password &&
        other.displayName == displayName;
  }

  @override
  int get hashCode {
    return username.hashCode ^
        password.hashCode ^
        displayName.hashCode;
  }
}

