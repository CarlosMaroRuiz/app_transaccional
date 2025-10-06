import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class PdfHelper {
  static Future<void> openPdf(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        if (context.mounted) {
          _showError(context, 'No se pudo abrir el PDF');
        }
      }
    } catch (e) {
      if (context.mounted) {
        _showError(context, 'Error al abrir el PDF: ${e.toString()}');
      }
    }
  }

  static Future<void> downloadPdf(BuildContext context, String url) async {
    await openPdf(context, url);
  }

  static void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }
}