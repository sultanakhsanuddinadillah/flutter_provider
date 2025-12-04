import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  String? _username;

  // Getter untuk memeriksa status login
  bool get isLoggedIn => _username != null;

  // Getter untuk mengambil nama user
  String? get username => _username;

  // Method untuk simulasi Login
  void login(String name) {
    if (name.isNotEmpty) {
      _username = name;
      // Memberitahu semua widget yang mendengarkan perubahan
      notifyListeners();
      print('User logged in: $_username');
    }
  }

  // Method untuk Logout (membersihkan state)
  void logout() {
    _username = null;
    // Memberitahu semua widget yang mendengarkan perubahan
    notifyListeners();
    print('User logged out');
  }
}
