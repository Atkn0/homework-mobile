import 'package:flutter/material.dart';
import '../data/auth_repository.dart';
import '../model/user.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthRepository _repository;

  AuthViewModel(this._repository);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  User? _currentUser;
  User? get currentUser => _currentUser;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String? message) {
    _errorMessage = message;
    notifyListeners();
  }

  Future<bool> login(String username, String password) async {
    _setLoading(true);
    _setError(null);

    try {
      final isValid = await _repository.validate(username, password);

      if (isValid) {
        final user = await _repository.getUser(username);
        _currentUser = user;
        await _repository.setLoggedIn(true, username: username);
        _setLoading(false);
        return true;
      } else {
        _setError('Kullanıcı adı veya şifre hatalı');
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _setError('Giriş yapılırken bir hata oluştu');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> signup(User user) async {
    _setLoading(true);
    _setError(null);

    try {
      final existingUser = await _repository.getUser(user.username);

      if (existingUser != null) {
        _setError('Bu kullanıcı adı zaten kullanılıyor');
        _setLoading(false);
        return false;
      }

      await _repository.saveUser(user);
      _currentUser = user;
      await _repository.setLoggedIn(true, username: user.username);
      _setLoading(false);
      return true;
    } catch (e) {
      _setError('Kayıt olunurken bir hata oluştu');
      _setLoading(false);
      return false;
    }
  }

  void logout() async {
    _currentUser = null;
    await _repository.setLoggedIn(false);
    notifyListeners();
  }

  Future<bool> checkLoginState() async {
    _setLoading(true);

    try {
      final isLoggedIn = await _repository.isLoggedIn();
      
      if (isLoggedIn) {
        _currentUser = await _repository.getCurrentUser();
      }
      
      _setLoading(false);
      return isLoggedIn;
    } catch (e) {
      _setLoading(false);
      return false;
    }
  }
}

