import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/user.dart';
import 'auth_repository.dart';

class LocalAuthRepository implements AuthRepository {
  static const String _usersKey = 'users';
  static const String _isLoggedInKey = 'isLoggedIn';
  static const String _currentUsernameKey = 'currentUsername';

  @override
  Future<void> saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getString(_usersKey);
    
    Map<String, dynamic> users = {};
    if (usersJson != null) {
      users = Map<String, dynamic>.from(jsonDecode(usersJson));
    }
    
    users[user.username] = jsonEncode(user.toJson());
    await prefs.setString(_usersKey, jsonEncode(users));
  }

  @override
  Future<User?> getUser(String username) async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getString(_usersKey);
    
    if (usersJson == null) return null;
    
    final users = Map<String, dynamic>.from(jsonDecode(usersJson));
    final userJson = users[username];
    
    if (userJson == null) return null;
    
    return User.fromJson(jsonDecode(userJson));
  }

  @override
  Future<bool> validate(String username, String password) async {
    final user = await getUser(username);
    
    if (user == null) return false;
    
    return user.password == password;
  }

  @override
  Future<void> setLoggedIn(bool value, {String? username}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, value);
    
    if (value && username != null) {
      await prefs.setString(_currentUsernameKey, username);
    } else if (!value) {
      await prefs.remove(_currentUsernameKey);
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  @override
  Future<User?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString(_currentUsernameKey);
    
    if (username == null) return null;
    
    return getUser(username);
  }
}

