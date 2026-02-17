import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {

  // Flutter WEB + Laravel localhost
  static const String baseUrl =
      "http://localhost:8000/api";

  // LOGIN
  static Future<bool> login(String email, String password) async {

    final response = await http.post(
      Uri.parse("$baseUrl/login"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      // guardar token
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("token", data["token"]);

      return true;
    }

    return false;
  }

  // LOGOUT
  static Future logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("token");
  }

  // obtener token
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("token");
  }
}
