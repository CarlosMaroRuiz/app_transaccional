import 'package:flutter/material.dart';
import 'package:movil_trans/core/exeptions/exception.dart';
import 'package:movil_trans/features/examenes/domain/entity/exam.dart';
import 'package:movil_trans/features/examenes/domain/usecase/exam_use_case.dart';

enum ExamsListStatus { initial, loading, success, error }

class ExamsListProvider with ChangeNotifier {
  final ExamUseCase examUseCase;

  ExamsListStatus _status = ExamsListStatus.initial;
  String? _errorMessage;
  List<Exam> _exams = [];
  bool _isDeletingExam = false;
  int? _deletingExamId;

  ExamsListProvider({required this.examUseCase}) {
    fetchExams();
  }

  ExamsListStatus get status => _status;
  String? get errorMessage => _errorMessage;
  List<Exam> get exams => _exams;
  bool get isLoading => _status == ExamsListStatus.loading;
  bool get hasExams => _exams.isNotEmpty;
  bool get isDeletingExam => _isDeletingExam;
  int? get deletingExamId => _deletingExamId;

  Future<void> fetchExams() async {
    _status = ExamsListStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _exams = await examUseCase.getExams();
      print(_exams);
      _status = ExamsListStatus.success;
    } on SesionException catch (e) {
      _status = ExamsListStatus.error;
      _errorMessage = e.message;
    } on ConnectionException catch (e) {
      _status = ExamsListStatus.error;
      _errorMessage = e.message;
    } on ServerException catch (e) {
      _status = ExamsListStatus.error;
      _errorMessage = e.message;
    } catch (e) {
      _status = ExamsListStatus.error;
      _errorMessage = "Error inesperado: ${e.toString()}";
    }

    notifyListeners();
  }

  Future<bool> deleteExam(int examId) async {
    _isDeletingExam = true;
    _deletingExamId = examId;
    notifyListeners();

    try {
      final success = await examUseCase.deleteExam(examId);

      if (success) {
        _exams.removeWhere((exam) => exam.id == examId);
      }

      _isDeletingExam = false;
      _deletingExamId = null;
      notifyListeners();

      return success;
    } on SesionException catch (e) {
      _isDeletingExam = false;
      _deletingExamId = null;
      _errorMessage = e.message;
      notifyListeners();
      return false;
    } on ConnectionException catch (e) {
      _isDeletingExam = false;
      _deletingExamId = null;
      _errorMessage = e.message;
      notifyListeners();
      return false;
    } on ServerException catch (e) {
      _isDeletingExam = false;
      _deletingExamId = null;
      _errorMessage = e.message;
      notifyListeners();
      return false;
    } catch (e) {
      _isDeletingExam = false;
      _deletingExamId = null;
      _errorMessage = "Error inesperado: ${e.toString()}";
      notifyListeners();
      return false;
    }
  }
}
