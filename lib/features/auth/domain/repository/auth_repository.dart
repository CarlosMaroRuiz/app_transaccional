abstract class AuthRepository {
  Future<String> signIn(String email, String password);
  Future<void> signUp(String email, String password);
  Future<String?> getToken();
  Future<void> logout();
}