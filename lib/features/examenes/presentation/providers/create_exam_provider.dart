import 'package:flutter/material.dart';
import 'package:movil_trans/core/exeptions/exception.dart';
import 'package:movil_trans/features/examenes/domain/usecase/exam_use_case.dart';

enum CreateExamStatus { initial, loading, success, error }

class CreateExamProvider with ChangeNotifier {
  final ExamUseCase examUseCase;
  
  CreateExamStatus _status = CreateExamStatus.initial;
  String? _errorMessage;
  String? _pdfUrl;
  String? _pdfFilename;
  
  CreateExamProvider({required this.examUseCase});
  
  CreateExamStatus get status => _status;
  String? get errorMessage => _errorMessage;
  String? get pdfUrl => _pdfUrl;
  String? get pdfFilename => _pdfFilename;
  
  Future<bool> createExam(String title, String description) async {
    _status = CreateExamStatus.loading;
    _errorMessage = null;
    notifyListeners();
    
    try {
      final result = await examUseCase.createExam(title, description);
      
      _pdfUrl = result['pdf_url'];
      _pdfFilename = result['pdf_filename'];
      _status = CreateExamStatus.success;
      notifyListeners();
      return true;
    } on SesionException catch (e) {
      _status = CreateExamStatus.error;
      _errorMessage = e.message;
      notifyListeners();
      return false;
    } on ConnectionException catch (e) {
      _status = CreateExamStatus.error;
      _errorMessage = e.message;
      notifyListeners();
      return false;
    } on ServerException catch (e) {
      _status = CreateExamStatus.error;
      _errorMessage = e.message;
      notifyListeners();
      return false;
    } catch (e) {
      _status = CreateExamStatus.error;
      _errorMessage = "Error inesperado: ${e.toString()}";
      notifyListeners();
      return false;
    }
  }
  
  void reset() {
    _status = CreateExamStatus.initial;
    _errorMessage = null;
    _pdfUrl = null;
    _pdfFilename = null;
    notifyListeners();
  }
}