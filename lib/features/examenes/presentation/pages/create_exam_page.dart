import 'package:flutter/material.dart';
import 'package:movil_trans/common/iu/widgets/primary_button.dart';
import 'package:movil_trans/features/examenes/presentation/providers/create_exam_provider.dart';
import 'package:movil_trans/features/examenes/presentation/widgets/success_exam_dialog.dart';
import 'package:provider/provider.dart';
import 'package:movil_trans/features/auth/presentation/widgets/input_labeled.dart';

class CreateExamPage extends StatefulWidget {
  const CreateExamPage({Key? key}) : super(key: key);

  @override
  State<CreateExamPage> createState() => _CreateExamPageState();
}

class _CreateExamPageState extends State<CreateExamPage> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _handleCreateExam() async {
    if (_formKey.currentState?.validate() ?? false) {
      final provider = Provider.of<CreateExamProvider>(context, listen: false);
      
      final success = await provider.createExam(
        _titleController.text,
        _descriptionController.text,
      );
      
      if (success && mounted) {
        _showSuccessDialog();
      }
    }
  }
  
  void _showSuccessDialog() {
    final provider = Provider.of<CreateExamProvider>(context, listen: false);
    
  
    SuccessExamDialog.show(
      context,
      pdfFilename: provider.pdfFilename ?? 'examen.pdf',
      pdfUrl: provider.pdfUrl,
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CreateExamProvider>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Crear Examen'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Nuevo Examen',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                
                const SizedBox(height: 8),
                
                const Text(
                  'Complete los campos para generar un nuevo examen',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                
                const SizedBox(height: 24),
                
                InputLabeled(
                  label: 'Título del Examen',
                  hintText: 'Ej. Examen de Matemáticas',
                  controller: _titleController,
                ),
                
                InputLabeled(
                  label: 'Descripción',
                  hintText: 'Ej. Examen sobre ecuaciones cuadráticas y álgebra',
                  controller: _descriptionController,
                ),
                
                if (provider.status == CreateExamStatus.error && provider.errorMessage != null)
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 16.0),
                    padding: const EdgeInsets.all(12.0),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8.0),
                      border: Border.all(color: Colors.red.withOpacity(0.3)),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.error_outline,
                          color: Theme.of(context).colorScheme.error,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            provider.errorMessage!,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                
                const SizedBox(height: 32),
                
                Center(
                  child: PrimaryButton(
                    text: 'Generar Examen',
                    onPressed: provider.status == CreateExamStatus.loading 
                        ? null 
                        : _handleCreateExam,
                    isLoading: provider.status == CreateExamStatus.loading,
                    width: 320,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}