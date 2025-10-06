import 'package:movil_trans/features/examenes/data/datasource/exam_remote_datasource.dart';
import 'package:movil_trans/features/examenes/domain/entity/exam.dart';
import 'package:movil_trans/features/examenes/domain/repository/exam_repository.dart';

class ExamRepositoryImpl implements ExamRepository{
  final ExamRemoteDataSource dataSource;
  
  ExamRepositoryImpl(this.dataSource);
  
  @override
  Future<Map<String, String>> createExam(String title, String description) async {
    try {
      final result = await dataSource.createExam(title, description);
      return {
        'pdf_url': result['pdf_url'] ?? '',
        'pdf_filename': result['pdf_filename'] ?? '',
      };
    } on Exception catch (e) {
      throw (e.toString());
    }
  }
  
  @override
  Future<List<Exam>> getExams() async {
    try {
      return await dataSource.getExams();
    } on Exception catch (e) {
      throw Exception(e.toString());
    }
  }
  
  @override
  Future<bool> deleteExam(int examId) async {
    try {
      return await dataSource.deleteExam(examId);
    } on Exception catch (e) {
      throw Exception(e.toString());
    }
  }
}