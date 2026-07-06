import 'package:flutter/material.dart';

enum MessageType { success, error, loading }

class MessageBanner extends StatelessWidget {
  const MessageBanner({required this.message, required this.type, super.key});
  final String? message;
  final MessageType type;
  @override
  Widget build(BuildContext context) {
    if (message == null || message!.isEmpty) return const SizedBox.shrink();
    final color = switch (type) {
      MessageType.success => Colors.green.shade700,
      MessageType.error => Colors.red.shade700,
      MessageType.loading => Colors.red.shade800
    };
    return Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Row(children: [
          if (type == MessageType.loading) ...[
            SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2, color: color)),
            const SizedBox(width: 10)
          ],
          Expanded(
              child: Text(message!,
                  style: TextStyle(color: color, fontWeight: FontWeight.w600))),
        ]));
  }
}
