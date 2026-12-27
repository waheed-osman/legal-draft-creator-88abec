import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

class ExportBridge {
  static Future<void> handleMessage(BuildContext context, String rawJson) async {
    try {
      final Map<String, dynamic> payload =
          jsonDecode(rawJson) as Map<String, dynamic>;
      final String action = (payload['action'] ?? '').toString();
      final String fileName = _sanitizeFileName(
        (payload['fileName'] ?? 'legal_document').toString(),
      );

      if (action == 'share_base64' || action == 'save_base64') {
        final String base64Data = (payload['data'] ?? '').toString();
        final String mime = (payload['mime'] ?? 'application/octet-stream').toString();
        if (base64Data.isEmpty) {
          _showSnack(context, 'تعذر قراءة بيانات الملف للتصدير');
          return;
        }
        final bytes = base64Decode(base64Data);
        final dir = await getTemporaryDirectory();
        final file = File('${dir.path}/$fileName');
        await file.writeAsBytes(bytes, flush: true);

        await Share.shareXFiles(
          [XFile(file.path, mimeType: mime, name: fileName)],
          subject: fileName,
        );
        return;
      }

      if (action == 'share_text') {
        final String text = (payload['text'] ?? '').toString();
        if (text.trim().isEmpty) return;
        await Share.share(text, subject: fileName);
        return;
      }

      if (action == 'print_html') {
        final String html = (payload['html'] ?? '').toString();
        if (html.trim().isEmpty) {
          _showSnack(context, 'لا يوجد محتوى للطباعة');
          return;
        }
        await Printing.layoutPdf(
          name: fileName,
          onLayout: (format) async => await Printing.convertHtml(
            format: format,
            html: html,
          ),
        );
        return;
      }

      if (action == 'toast') {
        final String message = (payload['message'] ?? '').toString();
        if (message.isNotEmpty) _showSnack(context, message);
      }
    } catch (e) {
      _showSnack(context, 'حدث خطأ أثناء تنفيذ العملية: $e');
    }
  }

  static String _sanitizeFileName(String name) {
    final cleaned = name.replaceAll(RegExp(r'[\\/:*?"<>|]'), '_').trim();
    return cleaned.isEmpty ? 'legal_document' : cleaned;
  }

  static void _showSnack(BuildContext context, String msg) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg, textDirection: TextDirection.rtl),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
