import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  static const String baseUrl = "http://10.0.2.2:8000"; // Android Emulator IP
  // OR use your local IP if testing on a real device

  static Future<bool> login(String email, String password) async {
    final url = Uri.parse("$baseUrl/login/");
    final response = await http.post(
      url,
      body: jsonEncode({"email": email, "password": password}),
      headers: {"Content-Type": "application/json"},
    );

    return response.statusCode == 200;
  }

  static Future<bool> register(String email, String password) async {
    final url = Uri.parse("$baseUrl/register/"); // ✅ IMPORTANT!
    final response = await http.post(
      url,
      body: jsonEncode({"email": email, "password": password}),
      headers: {"Content-Type": "application/json"},
    );

    return response.statusCode == 201;
  }
}
