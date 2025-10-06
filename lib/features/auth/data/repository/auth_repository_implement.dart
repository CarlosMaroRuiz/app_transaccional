import 'package:movil_trans/features/auth/data/datasource/services_auth.dart';
import 'package:movil_trans/features/auth/domain/repository/auth_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepositoryImplement implements AuthRepository {
  final ServicesAuth servicesAuth;
  static const String TOKEN_KEY = 'auth_token';
  
  AuthRepositoryImplement(this.servicesAuth);

  @override
  Future<String> signIn(String email, String password) async {
    try {
      final token = await servicesAuth.signIn(email, password);
      
      await _saveToken(token);
      
      return token;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> signUp(String email, String password) async {
    try {

      await servicesAuth.signUp(email, password);
    } catch (e) {
      // Propagar la excepción para que la capa superior pueda manejarla
      rethrow;
    }
  }

  @override
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(TOKEN_KEY);
  }

  @override
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(TOKEN_KEY);
  }
  
  Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(TOKEN_KEY, token);
  }
}