import 'dart:convert';
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:image/image.dart' as img;
import '../main.dart';
import '../models/product_result.dart';
import '../utils/country_names.dart';
import 'integrity_service.dart';
import 'user_preferences.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

const int _kMinOcrLength = 20;

/// Thrown when the backend rejects a scan with HTTP 429 (daily limit).
class ScanLimitException implements Exception {
  const ScanLimitException();
}

final String _kBaseUrl = dotenv.get('SERVER_ADDRESS', fallback: 'http://localhost:3000');

class ApiService {
  static Future<ProductResult> analyzeProduct(
    File imageFile, {
    String? ocrText,
  }) async {
    final currentIso = await UserPreferences.getCurrentCountry() ?? 'UA';
    final homeIso = await UserPreferences.getHomeCountry() ?? currentIso;
    final currentCountry = kIsoToCountry[currentIso] ?? currentIso;
    final homeCountry = kIsoToCountry[homeIso] ?? homeIso;

    final idToken = await FirebaseAuth.instance.currentUser?.getIdToken();
    if (idToken == null) throw Exception('Not authenticated');

    final integrityToken = await IntegrityService.getToken();
    final bytes = await compute(_resizeSync, await imageFile.readAsBytes());

    final request = http.MultipartRequest(
      'POST',
      Uri.parse('$_kBaseUrl/analyze'),
    )
      ..headers['Authorization'] = 'Bearer $idToken'
      ..fields['current_country'] = currentCountry
      ..fields['home_country'] = homeCountry
      // Fall back to the device language when the user hasn't explicitly
      // picked one in-app (appLocale stays null in that case).
      ..fields['ui_language'] = appLocale.value?.languageCode ??
          PlatformDispatcher.instance.locale.languageCode;

    if (integrityToken != null) {
      request.fields['integrity_token'] = integrityToken;
    }

    request.files.add(http.MultipartFile.fromBytes(
      'image',
      bytes,
      filename: 'photo.jpg',
      contentType: MediaType('image', 'jpeg'),
    ));

    if (ocrText != null && ocrText.trim().length >= _kMinOcrLength) {
      request.fields['ocr_text'] = ocrText;
    }

    final streamed =
        await request.send().timeout(const Duration(seconds: 60));
    final response = await http.Response.fromStream(streamed);

    return _parseResponse(response);
  }

  static ProductResult _parseResponse(http.Response response) {
    if (response.statusCode == 429) {
      throw const ScanLimitException();
    }
    if (response.statusCode != 200) {
      throw HttpException(
          'Server error ${response.statusCode}: ${response.body}');
    }

    final Map<String, dynamic> parsed;
    try {
      parsed = jsonDecode(response.body) as Map<String, dynamic>;
    } catch (_) {
      throw const FormatException('Could not parse server response as JSON');
    }

    String? analog = parsed['analog_suggestion'] as String?;
    if (analog != null &&
        (analog.isEmpty || analog.toLowerCase() == 'null')) {
      analog = null;
    }

    return ProductResult(
      id: '${DateTime.now().millisecondsSinceEpoch}',
      isProduct: parsed['is_product'] as bool? ?? true,
      originalName: parsed['original_name'] as String? ?? 'Unknown',
      translatedName: parsed['translated_name'] as String? ?? 'Unknown',
      description: parsed['description'] as String? ?? '',
      analogSuggestion: analog,
    );
  }

  /// Sends the photo, the AI reply, and the user's verdict to the backend
  /// so analysis quality can be reviewed. Best-effort: failures are silent —
  /// feedback must never break the UI.
  static Future<void> sendFeedback({
    required File imageFile,
    required ProductResult result,
    required String verdict,
  }) async {
    try {
      final idToken = await FirebaseAuth.instance.currentUser?.getIdToken();
      if (idToken == null) return;

      final bytes = await compute(_resizeSync, await imageFile.readAsBytes());

      final request = http.MultipartRequest(
        'POST',
        Uri.parse('$_kBaseUrl/feedback'),
      )
        ..headers['Authorization'] = 'Bearer $idToken'
        ..fields['verdict'] = verdict
        ..fields['analysis'] = jsonEncode({
          'original_name': result.originalName,
          'translated_name': result.translatedName,
          'description': result.description,
          'analog_suggestion': result.analogSuggestion,
        });

      request.files.add(http.MultipartFile.fromBytes(
        'image',
        bytes,
        filename: 'photo.jpg',
        contentType: MediaType('image', 'jpeg'),
      ));

      await request.send().timeout(const Duration(seconds: 30));
    } catch (_) {}
  }

  /// Deletes all server-side data for the current user (feedback + usage
  /// records) via the backend. Throws if the backend does not confirm
  /// success, so account deletion can be aborted and retried rather than
  /// leaving orphaned data that can no longer be matched to the user.
  static Future<void> deleteAccountData() async {
    final idToken = await FirebaseAuth.instance.currentUser?.getIdToken();
    if (idToken == null) throw Exception('Not authenticated');

    final response = await http
        .post(
          Uri.parse('$_kBaseUrl/account/delete'),
          headers: {'Authorization': 'Bearer $idToken'},
        )
        .timeout(const Duration(seconds: 30));

    if (response.statusCode != 200) {
      throw HttpException(
          'Account data deletion failed (${response.statusCode})');
    }
  }

  // Runs on a separate isolate via compute() to avoid blocking the UI.
  // Always re-encodes — even when no resize is needed — so EXIF metadata
  // (GPS, capture time, device info) is stripped on-device and never
  // leaves the phone.
  static Uint8List _resizeSync(Uint8List bytes) {
    const maxDimension = 1024;
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return bytes;
    final long =
        decoded.width > decoded.height ? decoded.width : decoded.height;
    final resized = long <= maxDimension
        ? decoded
        : decoded.width >= decoded.height
            ? img.copyResize(decoded, width: maxDimension)
            : img.copyResize(decoded, height: maxDimension);
    return img.encodeJpg(resized, quality: 85);
  }
}
