import 'dart:io';
import 'package:flutter/material.dart';
import '../models/product_result.dart';
import '../services/api_service.dart';

class ResultScreen extends StatelessWidget {
  final ProductResult result;
  final File imageFile;

  const ResultScreen({super.key, required this.result, required this.imageFile});

  Future<void> _sendFeedback(BuildContext context, String feedbackType) async {
    try {
      await ApiService.sendFeedback(result.id, feedbackType);
    } catch (_) {
      // Feedback is best-effort; don't block the user on failure
    }
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Thanks!'),
        duration: Duration(seconds: 1),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Result')),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(
                      imageFile,
                      height: 250,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _Field(label: 'Product', value: result.originalName),
                  const SizedBox(height: 12),
                  _Field(label: 'Translated', value: result.translatedName),
                  const SizedBox(height: 12),
                  _Field(label: 'Description', value: result.description),
                  if (result.analogSuggestion != null) ...[
                    const SizedBox(height: 12),
                    _Field(label: 'Local Analog', value: result.analogSuggestion!),
                  ],
                ],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Row(
                children: [
                  Expanded(
                    child: _FeedbackButton(
                      label: '✅ Correct',
                      color: Colors.green,
                      onTap: () => _sendFeedback(context, 'correct'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _FeedbackButton(
                      label: '🤏 Almost',
                      color: Colors.orange,
                      onTap: () => _sendFeedback(context, 'almost'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _FeedbackButton(
                      label: '❌ Wrong',
                      color: Colors.red,
                      onTap: () => _sendFeedback(context, 'wrong'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final String label;
  final String value;

  const _Field({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Colors.grey,
                letterSpacing: 0.8,
              ),
        ),
        const SizedBox(height: 4),
        Text(value, style: Theme.of(context).textTheme.bodyLarge),
      ],
    );
  }
}

class _FeedbackButton extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _FeedbackButton({
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 13)),
    );
  }
}
