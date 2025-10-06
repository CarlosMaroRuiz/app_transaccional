import 'package:movil_trans/features/examenes/domain/entity/exam.dart';

abstract class ExamRepository {
  Future<Map<String, String>> createExam(String title, String description);
  Future<List<Exam>> getExams();
  Future<bool> deleteExam(int examId);
}