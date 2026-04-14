import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class AuthProvider with ChangeNotifier {
  bool _isLoggedIn = false;
  String _username = '';

  bool get isLoggedIn => _isLoggedIn;
  String get username => _username;

  Future<void> checkLoginStatus() async {
    _isLoggedIn = await StorageService.getLoginStatus();
    if (_isLoggedIn) {
      _username = (await StorageService.getUsername()) ?? 'User';
    }
    notifyListeners();
  }

  Future<void> login(String username) async {
    await StorageService.saveLoginData(username);
    _isLoggedIn = true;
    _username = username;
    notifyListeners();
  }

  Future<void> logout() async {
    await StorageService.logout();
    _isLoggedIn = false;
    _username = '';
    notifyListeners();
  }
}
