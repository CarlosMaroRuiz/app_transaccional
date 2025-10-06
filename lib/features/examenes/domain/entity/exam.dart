class Exam {
  final int? id;
  final String title;
  final String description;
  final String? pdfUrl;
  final String? pdfFilename;
  final String? urlBucket;
  
  Exam({
    this.id,
    required this.title, 
    required this.description, 
    this.pdfUrl, 
    this.pdfFilename,
    this.urlBucket,
  });
}