import 'package:flutter/material.dart';
import 'package:movil_trans/features/examenes/presentation/providers/exams_list_provider.dart';
import 'package:movil_trans/features/examenes/presentation/widgets/exam_card.dart';
import 'package:provider/provider.dart';


class ListCards extends StatelessWidget {
  const ListCards({super.key});

  @override
  Widget build(BuildContext context) {
     final provider =Provider.of<ExamsListProvider>(context);
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: provider.exams.length,
      itemBuilder: (context, index) {
        final exam = provider.exams[index];
        return ExamCard(
          exam: exam,
          provider: provider,
        );
      },
    );
  }
  }