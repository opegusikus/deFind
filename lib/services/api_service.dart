import 'dart:convert';
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import '../main.dart';
import '../models/product_result.dart';
import '../utils/country_names.dart';
import 'integrity_service.dart';
import 'user_preferences.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

const int _kMinOcrLength = 20;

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
      ..fields['ui_language'] = appLocale.value?.languageCode ?? 'uk';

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

  static Future<void> sendFeedback(
      String resultId, String feedbackType) async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/feedback_log.json');

    List<dynamic> existing = [];
    if (await file.exists()) {
      try {
        existing = jsonDecode(await file.readAsString()) as List<dynamic>;
      } catch (_) {
        existing = [];
      }
    }

    existing.add({
      'result_id': resultId,
      'feedback_type': feedbackType,
      'timestamp': DateTime.now().toIso8601String(),
    });

    await file.writeAsString(jsonEncode(existing));
  }

  // Runs on a separate isolate via compute() to avoid blocking the UI.
  static Uint8List _resizeSync(Uint8List bytes) {
    const maxDimension = 1500;
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return bytes;
    final long =
        decoded.width > decoded.height ? decoded.width : decoded.height;
    if (long <= maxDimension) return bytes;
    final resized = decoded.width >= decoded.height
        ? img.copyResize(decoded, width: maxDimension)
        : img.copyResize(decoded, height: maxDimension);
    return img.encodeJpg(resized, quality: 85);
  }
}
