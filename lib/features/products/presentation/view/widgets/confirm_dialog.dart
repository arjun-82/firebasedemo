import 'package:flutter/material.dart';

Future<bool> showConfirm(
  BuildContext context, {
  required String title,
  String? content,
  required String bText,
  required void Function() success,
}) async {
  return await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(title),
          content: Text(content ?? ""),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                Navigator.pop(ctx);
                success.call();
              },
              child: Text(bText),
            ),
          ],
        ),
      ) ??
      false;
}
