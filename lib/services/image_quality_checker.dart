import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

const int _kDownsampleWidth = 400;
const double _kDarkThreshold = 40.0;
const double _kBrightThreshold = 230.0;
const double _kBlurThreshold = 400.0;

enum QualityIssue { blurry, tooDark, tooBright }

class QualityResult {
  final bool passed;
  final QualityIssue? issue;

  const QualityResult._({required this.passed, this.issue});
  const QualityResult.ok() : this._(passed: true);
  const QualityResult.failed(QualityIssue issue) : this._(passed: false, issue: issue);
}

class ImageQualityChecker {
  static Future<QualityResult> check(File imageFile) async {
    final bytes = await imageFile.readAsBytes();
    return compute(_checkQuality, bytes);
  }
}

QualityResult _checkQuality(Uint8List bytes) {
  final decoded = img.decodeImage(bytes);
  if (decoded == null) return const QualityResult.ok();

  final small = img.grayscale(
    decoded.width > _kDownsampleWidth
        ? img.copyResize(decoded, width: _kDownsampleWidth)
        : decoded,
  );

  final int totalPixels = small.width * small.height;

  double sum = 0.0;
  for (final p in small) {
    sum += p.r.toDouble();
  }
  final double mean = sum / totalPixels;

  if (mean < _kDarkThreshold) return const QualityResult.failed(QualityIssue.tooDark);
  if (mean > _kBrightThreshold) return const QualityResult.failed(QualityIssue.tooBright);

  double lapSum = 0.0;
  double lapSum2 = 0.0;
  int count = 0;

  for (int y = 1; y < small.height - 1; y++) {
    for (int x = 1; x < small.width - 1; x++) {
      final double center = small.getPixel(x, y).r.toDouble();
      final double top = small.getPixel(x, y - 1).r.toDouble();
      final double bottom = small.getPixel(x, y + 1).r.toDouble();
      final double left = small.getPixel(x - 1, y).r.toDouble();
      final double right = small.getPixel(x + 1, y).r.toDouble();

      final double lap = top + bottom + left + right - 4.0 * center;
      lapSum += lap;
      lapSum2 += lap * lap;
      count++;
    }
  }

  if (count == 0) return const QualityResult.ok();

  final double lapMean = lapSum / count;
  final double lapVariance = (lapSum2 / count) - (lapMean * lapMean);

  if (lapVariance < _kBlurThreshold) return const QualityResult.failed(QualityIssue.blurry);

  return const QualityResult.ok();
}
