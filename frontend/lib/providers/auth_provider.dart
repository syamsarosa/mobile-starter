import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  bool isLoggedIn = false;
  String username = "";

  AuthProvider() {
    loadFromLocal();
  }

  Future<void> loadFromLocal() async {
    final prefs = await SharedPreferences.getInstance();
    isLoggedIn = prefs.getBool("isLoggedIn") ?? false;
    username = prefs.getString("username") ?? "";
    notifyListeners();
  }

  Future<void> login(String name) async {
    username = name;
    isLoggedIn = true;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("isLoggedIn", true);
    await prefs.setString("username", name);

    notifyListeners();
  }

  Future<void> logout() async {
    username = "";
    isLoggedIn = false;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("isLoggedIn");
    await prefs.remove("username");

    notifyListeners();
  }
}
