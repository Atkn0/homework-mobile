import '../model/user.dart';

abstract class AuthRepository {
  Future<void> saveUser(User user);
  
  Future<User?> getUser(String username);
  
  Future<bool> validate(String username, String password);
  
  Future<void> setLoggedIn(bool value, {String? username});
  
  Future<bool> isLoggedIn();
  
  Future<User?> getCurrentUser();
}

