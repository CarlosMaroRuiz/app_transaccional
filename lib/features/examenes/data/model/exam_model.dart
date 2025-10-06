

import 'package:movil_trans/features/examenes/domain/entity/exam.dart';

class ExamModel extends Exam {
  ExamModel({
    int? id,
    required String title,
    String description = '',
    String? pdfUrl,
    String? pdfFilename,
    String? urlBucket,
  }) : super(
    id: id,
    title: title,
    description: description,
    pdfUrl: pdfUrl,
    pdfFilename: pdfFilename,
    urlBucket: urlBucket,
  );
  
  factory ExamModel.fromJson(Map<String, dynamic> json) {
    return ExamModel(
      id: json['id'],
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      pdfUrl: json['pdf_url'],
      pdfFilename: json['pdf_filename'],
      urlBucket: json['url_bucket'],
    );
  }
  
  factory ExamModel.fromListJson(Map<String, dynamic> json) {
    return ExamModel(
      id: json['id'],
      title: json['title'] ?? '',
      description: '', 
      urlBucket: json['url_bucket'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      if (pdfUrl != null) 'pdf_url': pdfUrl,
      if (pdfFilename != null) 'pdf_filename': pdfFilename,
      if (urlBucket != null) 'url_bucket': urlBucket,
    };
  }
}