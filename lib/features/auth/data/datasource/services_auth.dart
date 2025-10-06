import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:movil_trans/core/exeptions/exception.dart';
import 'package:movil_trans/core/network/http_client.dart';

abstract class ServicesAuth {
  Future<String> signIn(String email, String password);
  Future<void> signUp(String email, String password);
}

class ServicesAuthImpl implements ServicesAuth {
  final http.Client client;

  ServicesAuthImpl({http.Client? client})
    : client = client ?? HttpClient().client;

  @override
  Future<String> signIn(String email, String password) async {
    final jsonBody = json.encode({'email': email, 'password': password});

    try {
      final response = await client.post(
        Uri.parse('https://catdevelop.freedynamicdns.org/auth/login'),

        body: jsonBody,

        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return data['token'] ?? '';
      } else {
        throw SesionException();
      }
    } catch (e) {
      throw SesionException();
    }
  }

  @override
  Future<void> signUp(String email, String password) async {
    final jsonBody = json.encode({'email': email, 'password': password});

    try {
      final response = await client.post(
        Uri.parse('https://catdevelop.freedynamicdns.org/auth/register'),
        body: jsonBody,
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode != 201 && response.statusCode != 200) {
        throw SesionException();
      }
    } catch (e) {
      throw SesionException();
    }
  }
}
