import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class AuthService {

  // REGISTER
  static Future<bool> register(
      String username, String password, String nim) async {

    final prefs = await SharedPreferences.getInstance();
    List users = jsonDecode(prefs.getString('users') ?? '[]');

    // cek username sudah ada
    for (var user in users) {
      if (user['username'] == username) {
        return false;
      }
    }

    users.add({
      "username": username,
      "password": password,
      "nim": nim,
      "kelas": "-",
      "universitas": "-"
    });

    await prefs.setString('users', jsonEncode(users));
    return true;
  }

  // LOGIN
  static Future<bool> login(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    List users = jsonDecode(prefs.getString('users') ?? '[]');

    for (var user in users) {
      if (user['username'] == username &&
          user['password'] == password) {

        // cukup simpan currentUser
        await prefs.setString('currentUser', jsonEncode(user));
        return true;
      }
    }

    return false;
  }

  // GET USER
  static Future<Map<String, dynamic>?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString('currentUser');

    if (data != null) {
      return jsonDecode(data);
    }
    return null;
  }

  // UPDATE PROFILE
  static Future<void> updateProfile(Map<String, dynamic> updatedUser) async {
    final prefs = await SharedPreferences.getInstance();

    List users = jsonDecode(prefs.getString('users') ?? '[]');

    for (int i = 0; i < users.length; i++) {
      if (users[i]['username'] == updatedUser['username']) {
        users[i] = updatedUser;
      }
    }

    await prefs.setString('users', jsonEncode(users));
    await prefs.setString('currentUser', jsonEncode(updatedUser));
  }

  // LOGOUT
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('currentUser'); // 🔥 ini penting
  }

  // CEK LOGIN
  static Future<bool> isLogin() async {
    final prefs = await SharedPreferences.getInstance();
    String? user = prefs.getString('currentUser');
    return user != null;
  }
}