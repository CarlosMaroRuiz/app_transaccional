class SesionException implements Exception {
  final String message;
  SesionException([this.message = "Error al iniciar sesión"]);
  @override
  String toString() {
    return message;
  }
}

class ConnectionException implements Exception {
  final String message;
  ConnectionException([this.message = "Error de conexión"]);
  @override
  String toString() {
    return message;
  }
}

class ServerException implements Exception {
  final String message;
  ServerException([this.message = "Error en el servidor"]);
}