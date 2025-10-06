
import 'package:movil_trans/features/auth/domain/repository/auth_repository.dart';

class UserUseCase {
  final AuthRepository repository;
  
  // Constructor
  UserUseCase(this.repository);


  Future<String> signIn(String email, String password) async {
    return await repository.signIn(email, password);
  }
  
  Future<void> signUp(String email, String password) async {
    await repository.signUp(email, password);
  }
  Future<String?> getToken() async {
    return await repository.getToken();
  }
  Future<void> logout() async {
    await repository.logout();
  }
}