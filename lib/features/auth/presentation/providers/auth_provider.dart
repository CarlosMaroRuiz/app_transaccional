import 'package:flutter/material.dart';
import 'package:movil_trans/features/auth/domain/usecases/user_use_case.dart';

enum AuthStatus { initial, authenticated, unauthenticated, loading, error }

class AuthProvider with ChangeNotifier {
  final UserUseCase userUseCase;


  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  AuthStatus _status = AuthStatus.initial;
  String? _token;
  String? _errorMessage;

  AuthProvider(this.userUseCase) {
    _checkAuthStatus();
  }

  // Getters
  AuthStatus get status => _status;
  String? get token => _token;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _status == AuthStatus.authenticated;

  // Inicialización - verificar si hay un token existente
  Future<void> _checkAuthStatus() async {
    _status = AuthStatus.loading;
    notifyListeners();

    try {
      _token = await userUseCase.getToken();
      _status = _token != null && _token!.isNotEmpty
          ? AuthStatus.authenticated
          : AuthStatus.unauthenticated;
    } catch (e) {
      _status = AuthStatus.unauthenticated;
      _errorMessage = "Error al verificar la autenticación";
    }

    notifyListeners();
  }

  // Iniciar sesión
  Future<bool> signIn() async {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _token = await userUseCase.signIn(
        emailController.text.trim(),
        passwordController.text.trim(),
      );
      _status = AuthStatus.authenticated;
      
      notifyListeners();
      return true;
    } catch (e) {
      _status = AuthStatus.error;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Registrarse
  Future<bool> signUp() async {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      await userUseCase.signUp(
        emailController.text.trim(),
        passwordController.text.trim(),
      );
      // Puedes decidir si autenticas automáticamente después
      _status = AuthStatus.unauthenticated;
      notifyListeners();
      return true;
    } catch (e) {
      _status = AuthStatus.error;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Cerrar sesión
  Future<void> logout() async {
    _status = AuthStatus.loading;
    notifyListeners();

    try {
      await userUseCase.logout();
      _token = null;
      _status = AuthStatus.unauthenticated;
      // Limpio también los controladores
      emailController.clear();
      passwordController.clear();
    } catch (e) {
      _errorMessage = "Error al cerrar sesión";
      _status = AuthStatus.unauthenticated;
    }

    notifyListeners();
  }

  // Limpiar errores
  void clearError() {
    _errorMessage = null;
    if (_status == AuthStatus.error) {
      _status = AuthStatus.unauthenticated;
    }
    notifyListeners();
  }

 

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void clearControllers() {
  emailController.clear();
  passwordController.clear();
}
}
