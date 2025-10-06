import 'dart:convert';
import 'package:movil_trans/core/auth/token_manager.dart';
import 'package:movil_trans/core/exeptions/exception.dart';
import 'package:movil_trans/core/network/http_client.dart';
import 'package:movil_trans/features/examenes/data/model/exam_model.dart';

abstract class ExamRemoteDataSource {
  Future<Map<String, dynamic>> createExam(String title, String description);
  Future<List<ExamModel>> getExams();
  Future<bool> deleteExam(int examId);
}

class ExamRemoteDataSourceImpl implements ExamRemoteDataSource {
  final HttpClient httpClient;
  final TokenManager tokenManager;
  
  ExamRemoteDataSourceImpl({
    HttpClient? httpClient,
    TokenManager? tokenManager,
  }) : this.httpClient = httpClient ?? HttpClient(),
       this.tokenManager = tokenManager ?? TokenManager();
  
  @override
  Future<Map<String, dynamic>> createExam(String title, String description) async {
    final url = Uri.parse('https://catdevelop.freedynamicdns.org/exam/create');
    
    try {
 
      final headers = await tokenManager.getAuthHeaders();
      
      final response = await httpClient.client.post(
        url,
        headers: headers,
        body: json.encode({
          'title': title,
          'description': description
        }),
      );
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        
        return {
          'pdf_url': responseData['pdf_url'] ?? '',
          'pdf_filename': responseData['pdf_filename'] ?? '',
        };
      } else if (response.statusCode == 401) {
        throw SesionException("No autorizado para crear examen. Su sesión puede haber expirado.");
      } else {
        throw ServerException("Error al crear el examen: código ${response.statusCode}");
      }
    } catch (e) {
      if (e is SesionException || e is ServerException) {
        rethrow;
      }
      throw ConnectionException("Error de conexión al crear el examen: ${e.toString()}");
    }
  }
  
  @override
  Future<List<ExamModel>> getExams() async {
    final url = Uri.parse('https://catdevelop.freedynamicdns.org/exam/list');
    
    try {
   
      final headers = await tokenManager.getAuthHeaders();
      
      final response = await httpClient.client.get(
        url,
        headers: headers,
      );
      
      if (response.statusCode == 200) {
        final List<dynamic> responseData = json.decode(response.body);
        
        return responseData
            .map<ExamModel>((json) => ExamModel.fromListJson(json))
            .toList();
      } else if (response.statusCode == 404) {
        // Devolver lista vacía si no hay exámenes
        return [];
      } else if (response.statusCode == 401) {
        throw SesionException("No autorizado para obtener exámenes. Su sesión puede haber expirado.");
      } else {
        throw ServerException("Error al obtener exámenes: código ${response.statusCode}");
      }
    } catch (e) {
      if (e is SesionException || e is ServerException) {
        rethrow;
      }
      throw ConnectionException("Error de conexión al obtener exámenes: ${e.toString()}");
    }
  }
  
  @override
  Future<bool> deleteExam(int examId) async {
    final url = Uri.parse('https://catdevelop.freedynamicdns.org/exam/delete/$examId');
    
    try {
      // Obtener headers con token de autorización
      final headers = await tokenManager.getAuthHeaders();
      
      final response = await httpClient.client.delete(
        url,
        headers: headers,
      );
      
      if (response.statusCode == 200 || response.statusCode == 204) {
        return true;  // Éxito: examen eliminado
      } else if (response.statusCode == 404) {
        throw ServerException("El examen no existe o ya fue eliminado");
      } else if (response.statusCode == 401) {
        throw SesionException("No autorizado para eliminar examen. Su sesión puede haber expirado.");
      } else {
        throw ServerException("Error al eliminar el examen: código ${response.statusCode}");
      }
    } catch (e) {
      if (e is SesionException || e is ServerException) {
        rethrow;
      }
      throw ConnectionException("Error de conexión al eliminar el examen: ${e.toString()}");
    }
  }
}