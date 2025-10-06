import 'package:flutter/material.dart';
import 'package:movil_trans/features/examenes/presentation/providers/exams_list_provider.dart';
import 'package:movil_trans/features/examenes/presentation/widgets/error_exams_view.dart';
import 'package:movil_trans/features/examenes/presentation/widgets/list_card.dart';
import 'package:provider/provider.dart';
import 'package:movil_trans/features/examenes/presentation/widgets/empty_exams_view.dart';

class ExamsListPage extends StatelessWidget {
  const ExamsListPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ExamsListProvider>(context);

    return Column(
      children: [
        AppBar(
          title: Text('Mis Exámenes'),
          actions: [
            IconButton(
              icon: Icon(Icons.refresh),
              onPressed: provider.isLoading ? null : provider.fetchExams,
              tooltip: 'Actualizar',
            ),
          ],
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: provider.fetchExams,
            child: _buildContent(context, provider),
          ),
        ),
      ],
    );
  }

  Widget _buildContent(BuildContext context, ExamsListProvider provider) {
    if (provider.isLoading && provider.exams.isEmpty) {
      return Center(child: CircularProgressIndicator());
    }

    if (provider.status == ExamsListStatus.error) {
      return ErrorExamsView(
        errorMessage: provider.errorMessage,
        onRetry: provider.fetchExams,
      );
    }

    if (provider.exams.isEmpty) {
      return const EmptyExamsView();
    }

    return ListCards();
  }
}
