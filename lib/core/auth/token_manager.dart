// lib/core/auth/token_manager.dart
import 'package:shared_preferences/shared_preferences.dart';

class TokenManager {
  static const String TOKEN_KEY = 'auth_token';
  
  // Singleton pattern
  static final TokenManager _instance = TokenManager._internal();
  
  factory TokenManager() {
    return _instance;
  }
  
  TokenManager._internal();
  

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(TOKEN_KEY);
  }
  

  Future<bool> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    return await prefs.setString(TOKEN_KEY, token);
  }
  

  Future<bool> removeToken() async {
    final prefs = await SharedPreferences.getInstance();
    return await prefs.remove(TOKEN_KEY);
  }
  

  Future<bool> hasToken() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }
  

  Future<Map<String, String>> getAuthHeaders() async {
    final token = await getToken();
    return {
      'Content-Type': 'application/json',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };
  }
}