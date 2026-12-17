import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import '../models/history_entry.dart';
import '../models/product_result.dart';
import '../services/api_service.dart';
import '../services/history_service.dart';
import '../services/ocr_service.dart';

/// Background for value containers (product name, translation, analogs).
const Color _kValueChipColor = Color(0xFF0F8F76);

class ResultScreen extends StatefulWidget {
  final File imageFile;
  final HistoryEntry? historyEntry;

  const ResultScreen({
    super.key,
    required this.imageFile,
    this.historyEntry,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  ProductResult? _result;
  HistoryEntry? _entry;
  String? _error;
  String? _ocrText;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    if (widget.historyEntry != null) {
      _entry = widget.historyEntry;
      _result = _entry!.toProductResult();
      _loading = false;
    } else {
      _analyze();
    }
  }

  Future<void> _analyze() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final ocrText = kOcrEnabled ? await OcrService.extractText(widget.imageFile) : '';
      final result = await ApiService.analyzeProduct(widget.imageFile, ocrText: ocrText);
      HistoryEntry? entry;
      if (result.isProduct) {
        entry = await HistoryService.save(result, widget.imageFile);
      }
      if (!mounted) return;
      setState(() {
        _result = result;
        _entry = entry;
        _ocrText = ocrText;
        _loading = false;
      });
    } on ScanLimitException {
      if (!mounted) return;
      setState(() {
        _error = context.l10n.homeNoScansRemaining;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _sendFeedback(int feedbackValue) async {
    if (_entry == null) return;
    final isChange = _entry!.feedback != null;
    await HistoryService.setFeedback(_entry!, feedbackValue);
    if (!isChange && _result != null) {
      // Fire-and-forget: photo + AI reply + verdict, disclosed under the buttons.
      unawaited(ApiService.sendFeedback(
        imageFile: widget.imageFile,
        result: _result!,
        verdict: switch (feedbackValue) {
          HistoryService.feedbackCorrect => 'correct',
          HistoryService.feedbackAlmost => 'almost',
          _ => 'wrong',
        },
      ));
    }
    if (!mounted) return;
    setState(() {});
    if (!isChange) Navigator.pop(context);
  }

  void _showFullImage(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => GestureDetector(
        onTap: () => Navigator.pop(ctx),
        child: ColoredBox(
          color: Colors.black87,
          child: Center(
            child: Image.file(
              widget.imageFile,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.resultTitle)),
      body: _loading
          ? _buildLoading(l10n)
          : _error != null
              ? _buildError(l10n)
              : _result?.isProduct == false
                  ? _buildNotProduct(l10n)
                  : _buildResult(l10n),
    );
  }

  Widget _buildLoading(AppLocalizations l10n) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: AspectRatio(
                aspectRatio: 1,
                child: Image.file(
                  widget.imageFile,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(height: 48),
          const CircularProgressIndicator(),
          const SizedBox(height: 20),
          Text(
            l10n.resultAnalyzing,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildError(AppLocalizations l10n) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, size: 52, color: Colors.red[400]),
            const SizedBox(height: 16),
            Text(
              l10n.resultCouldNotAnalyze,
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              _error!,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),
            FilledButton.icon(
              onPressed: _analyze,
              icon: const Icon(Icons.refresh),
              label: Text(l10n.resultRetry),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotProduct(AppLocalizations l10n) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.no_photography_outlined, size: 52,
                color: Theme.of(context).colorScheme.onSurfaceVariant),
            const SizedBox(height: 16),
            Text(
              l10n.resultNotAProduct,
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),
            FilledButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.camera_alt_outlined),
              label: Text(l10n.resultRetry),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResult(AppLocalizations l10n) {
    final result = _result!;
    final entry = _entry;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => _showFullImage(context),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: Image.file(
                        widget.imageFile,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                if (kOcrEnabled && kDebugMode && _ocrText != null && _ocrText!.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.amber.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.amber.shade300),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'OCR TEXT (debug)',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: Colors.amber.shade800,
                            letterSpacing: 0.8,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _ocrText!,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.amber.shade900,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                _Field(
                  label: l10n.resultFieldProduct,
                  value: result.originalName,
                  emphasized: true,
                ),
                const SizedBox(height: 12),
                _Field(
                  label: l10n.resultFieldTranslated,
                  value: result.translatedName,
                  emphasized: true,
                ),
                const SizedBox(height: 12),
                _Field(label: l10n.resultFieldDescription, value: result.description),
                if (result.analogSuggestions.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  _ChipField(
                    label: l10n.resultFieldAnalog,
                    values: result.analogSuggestions,
                  ),
                ],
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: Text(
                    l10n.resultFeedbackQuestion,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
              children: [
                Expanded(
                  child: _FeedbackButton(
                    label: l10n.resultFeedbackCorrect,
                    icon: Icons.check,
                    color: Colors.green,
                    currentFeedback: entry?.feedback,
                    value: HistoryService.feedbackCorrect,
                    onTap: () => _sendFeedback(HistoryService.feedbackCorrect),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _FeedbackButton(
                    label: l10n.resultFeedbackDontKnow,
                    icon: Icons.remove,
                    color: Colors.orange,
                    currentFeedback: entry?.feedback,
                    value: HistoryService.feedbackAlmost,
                    onTap: () => _sendFeedback(HistoryService.feedbackAlmost),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _FeedbackButton(
                    label: l10n.resultFeedbackWrong,
                    icon: Icons.close,
                    color: Colors.red,
                    currentFeedback: entry?.feedback,
                    value: HistoryService.feedbackWrong,
                    onTap: () => _sendFeedback(HistoryService.feedbackWrong),
                  ),
                ),
              ],
                ),
              ],
            ),
      ),
    );
  }
}

/// A labelled group rendering one filled pill per value, so each suggestion
/// reads as a distinct item rather than free-form text.
class _ChipField extends StatelessWidget {
  final String label;
  final List<String> values;

  const _ChipField({
    required this.label,
    required this.values,
  });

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
        const SizedBox(height: 6),
        for (var i = 0; i < values.length; i++) ...[
          if (i > 0) const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            decoration: const BoxDecoration(
              color: _kValueChipColor,
              // Fully rounded: the radius clamps to half the height, giving
              // semicircular ends regardless of the text length.
              borderRadius: BorderRadius.all(Radius.circular(999)),
            ),
            child: Text(
              values[i],
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w500,
                height: 1.3,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _Field extends StatelessWidget {
  final String label;
  final String value;

  /// Bolder and slightly larger — used for the product name and translation.
  final bool emphasized;

  const _Field({
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: textTheme.labelSmall?.copyWith(
            color: Colors.grey,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: emphasized
              ? textTheme.bodyLarge?.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                )
              : textTheme.bodyLarge,
        ),
      ],
    );
  }
}

class _FeedbackButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final int value;
  final int? currentFeedback;
  final VoidCallback onTap;

  const _FeedbackButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.value,
    required this.currentFeedback,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasFeedback = currentFeedback != null;
    final isSelected = currentFeedback == value;
    final active = !hasFeedback || isSelected;

    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: active ? color : Colors.grey[200],
        foregroundColor: active ? Colors.white : Colors.grey[400],
        elevation: active ? 2 : 0,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
