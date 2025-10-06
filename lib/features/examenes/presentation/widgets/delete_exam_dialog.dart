import 'package:movil_trans/features/examenes/domain/entity/exam.dart';
import 'package:flutter/material.dart';
class DeleteExamDialog extends StatelessWidget {
  final Exam exam;
  final VoidCallback onConfirm;

  const DeleteExamDialog({
    Key? key,
    required this.exam,
    required this.onConfirm,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Eliminar Examen'),
      content: Text(
        '¿Estás seguro de que deseas eliminar el examen "${exam.title}"?',
        style: const TextStyle(fontSize: 16),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.error,
            foregroundColor: Colors.white,
          ),
          onPressed: onConfirm,
          child: const Text('Eliminar'),
        ),
      ],
    );
  }
}