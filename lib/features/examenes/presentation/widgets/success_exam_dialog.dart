import 'package:flutter/material.dart';
import 'package:movil_trans/core/routes/app_routes.dart';
import 'package:url_launcher/url_launcher.dart';

class SuccessExamDialog extends StatelessWidget {
  final String pdfFilename;
  final String? pdfUrl;

  const SuccessExamDialog({
    Key? key,
    required this.pdfFilename,
    this.pdfUrl,
  }) : super(key: key);

  Future<void> _openPdf(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('No se pudo abrir el PDF')),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al abrir el PDF: ${e.toString()}')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('¡Examen creado!'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('El examen se ha creado correctamente.'),
          const SizedBox(height: 10),
          Text('Archivo: $pdfFilename'),
          const SizedBox(height: 16),
          if (pdfUrl != null && pdfUrl!.isNotEmpty)
            InkWell(
              onTap: () => _openPdf(context, pdfUrl!),
              child: Row(
                children: [
                  Icon(
                    Icons.picture_as_pdf,
                    color: Theme.of(context).colorScheme.primary,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Ver PDF',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
      actions: [
        ElevatedButton(
          onPressed: () {
            Navigator.of(context).pop();
            Navigator.of(context).pushReplacementNamed(AppRoutes.main);
          },
          child: const Text('Volver al inicio'),
        ),
      ],
    );
  }

  // Método estático para mostrar el diálogo fácilmente
  static void show(
    BuildContext context, {
    required String pdfFilename,
    String? pdfUrl,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => SuccessExamDialog(
        pdfFilename: pdfFilename,
        pdfUrl: pdfUrl,
      ),
    );
  }
}