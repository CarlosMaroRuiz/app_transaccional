import 'package:movil_trans/features/examenes/domain/entity/exam.dart';
import 'package:movil_trans/features/examenes/domain/repository/exam_repository.dart';

class ExamUseCase {
  final ExamRepository repository;
  
  ExamUseCase(this.repository);
  
  Future<Map<String, String>> createExam(String title, String description) async {
    return await repository.createExam(title, description);
  }
  

  Future<List<Exam>> getExams() async {
    return await repository.getExams();
  }
  
  Future<bool> deleteExam(int examId) async {
    return await repository.deleteExam(examId);
  }
}