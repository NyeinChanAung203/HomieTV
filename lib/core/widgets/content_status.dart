import 'package:flutter/material.dart';

class ContentStatus extends StatelessWidget {
  const ContentStatus({
    super.key,
    required this.message,
    this.actionLabel,
    this.onAction,
  }) : assert((actionLabel == null) == (onAction == null));

  const ContentStatus.retry({
    super.key,
    required this.message,
    required VoidCallback onRetry,
  }) : actionLabel = 'Retry',
       onAction = onRetry;

  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final label = actionLabel;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center),
            if (label != null) ...[
              const SizedBox(height: 12),
              FilledButton(onPressed: onAction, child: Text(label)),
            ],
          ],
        ),
      ),
    );
  }
}
