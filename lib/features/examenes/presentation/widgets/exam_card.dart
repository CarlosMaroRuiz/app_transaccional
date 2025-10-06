import 'package:flutter/material.dart';
import 'package:movil_trans/features/examenes/domain/entity/exam.dart';
import 'package:movil_trans/features/examenes/helpers/pdf_helper.dart';
import 'package:movil_trans/features/examenes/presentation/providers/exams_list_provider.dart';

import 'delete_exam_dialog.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final ExamsListProvider provider;

  const ExamCard({
    Key? key,
    required this.exam,
    required this.provider,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool isDeleting = provider.isDeletingExam &&
        provider.deletingExamId != null &&
        exam.id != null &&
        provider.deletingExamId == exam.id;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Título y descripción
            Text(
              exam.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              exam.description,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 16),
            
        
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _buildDeleteButton(context, isDeleting),
                const SizedBox(width: 8),
                _buildViewButton(context),
                const SizedBox(width: 8),
                _buildDownloadButton(context),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDeleteButton(BuildContext context, bool isDeleting) {
    return IconButton(
      icon: isDeleting
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Icon(
              Icons.delete_outline,
              color: Theme.of(context).colorScheme.error,
            ),
      onPressed: isDeleting || exam.id == null
          ? null
          : () => _showDeleteDialog(context),
      tooltip: 'Eliminar examen',
    );
  }

  Widget _buildViewButton(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: (exam.urlBucket ?? '').isNotEmpty
          ? () => PdfHelper.openPdf(context, exam.urlBucket!)
          : null,
      icon: const Icon(Icons.visibility),
      label: const Text('Ver'),
    );
  }

  Widget _buildDownloadButton(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: (exam.urlBucket ?? '').isNotEmpty
          ? () => PdfHelper.downloadPdf(context, exam.urlBucket!)
          : null,
      icon: const Icon(Icons.download),
      label: const Text('Descargar'),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => DeleteExamDialog(
        exam: exam,
        onConfirm: () => _handleDelete(context, dialogContext),
      ),
    );
  }

  Future<void> _handleDelete(
    BuildContext context,
    BuildContext dialogContext,
  ) async {
    Navigator.of(dialogContext).pop();
    final success = await provider.deleteExam(exam.id!);

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            success
                ? 'Examen eliminado correctamente'
                : 'Error al eliminar el examen: ${provider.errorMessage}',
          ),
          backgroundColor: success
              ? Colors.green
              : Theme.of(context).colorScheme.error,
        ),
      );
    }
  }
}
