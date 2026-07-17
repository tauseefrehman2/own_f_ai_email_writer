import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppUiActions {
  static Future<void> copyText(BuildContext context, String text, {String message = 'Copied to clipboard'}) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  static void showMessage(BuildContext context, String message) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  static Future<void> shareText(BuildContext context, String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Share is not integrated yet. Text copied instead.')),
    );
  }

  static Future<String?> editText(
    BuildContext context, {
    required String initialValue,
    String title = 'Edit Text',
  }) async {
    final controller = TextEditingController(text: initialValue);
    try {
      return await showDialog<String>(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title: Text(title),
            content: TextField(
              controller: controller,
              maxLines: 10,
              minLines: 5,
              decoration: const InputDecoration(
                alignLabelWithHint: true,
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(dialogContext, controller.text),
                child: const Text('Use Text'),
              ),
            ],
          );
        },
      );
    } finally {
      controller.dispose();
    }
  }
}
