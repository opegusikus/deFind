import 'dart:convert';
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import '../models/product_result.dart';
import 'user_preferences.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

const int _kMinOcrLength = 20;

final String _kBaseUrl = dotenv.get('SERVER_ADDRESS', fallback: 'http://localhost:3000');

class ApiService {
  static Future<ProductResult> analyzeProduct(
    File imageFile, {
    String? ocrText,
  }) async {
    final currentCountry =
        await UserPreferences.getCurrentCountry() ?? 'Ukraine';
    final homeCountry =
        await UserPreferences.getHomeCountry() ?? currentCountry;
    final sameCountry =
        currentCountry.toLowerCase() == homeCountry.toLowerCase();

    if (kMockMode) {
      await Future.delayed(const Duration(seconds: 2));
      return ProductResult(
        id: '${DateTime.now().millisecondsSinceEpoch}',
        originalName: 'Coca-Cola Classic',
        translatedName: 'Кока-Кола Класик',
        description: 'Газований безалкогольний напій з характерним смаком коли. '
            'Один з найвідоміших брендів у світі.',
        analogSuggestion: sameCountry ? null : 'Local analog in $homeCountry',
      );
    }

    final http.Response response;
    if (ocrText != null && ocrText.trim().length >= _kMinOcrLength) {
      response = await _sendTextRequest(
          ocrText, currentCountry, homeCountry, sameCountry);
    } else {
      response = await _sendImageRequest(
          imageFile, currentCountry, homeCountry, sameCountry);
    }

    return _parseResponse(response);
  }

  static Future<http.Response> _sendTextRequest(
    String ocrText,
    String currentCountry,
    String homeCountry,
    bool sameCountry,
  ) {
    final prompt = sameCountry
        ? 'The following text was extracted from a product label: "$ocrText"\n\n'
            'Identify the product. The user is in $currentCountry (their home country).\n'
            'Respond ONLY with valid JSON in this exact format:\n'
            '{\n'
            '  "original_name": "product name in its original language",\n'
            '  "translated_name": "назва товару українською мовою",\n'
            '  "description": "короткий опис товару українською (1-2 речення)",\n'
            '  "analog_suggestion": null\n'
            '}\n'
            'If you cannot identify a product from the text, use "Unknown product" for original_name. '
            'Do not include any text outside the JSON object.'
        : 'The following text was extracted from a product label: "$ocrText"\n\n'
            'The product is from $currentCountry. '
            'The user is from $homeCountry and wants a locally available equivalent.\n'
            'Respond ONLY with valid JSON in this exact format:\n'
            '{\n'
            '  "original_name": "product name in its original language",\n'
            '  "translated_name": "назва товару українською мовою",\n'
            '  "description": "короткий опис товару українською (1-2 речення)",\n'
            '  "analog_suggestion": "name of equivalent product available in $homeCountry, or null if none"\n'
            '}\n'
            'If you cannot identify a product from the text, use "Unknown product" for original_name. '
            'Do not include any text outside the JSON object.';

    return http
        .post(
          Uri.parse('https://api.anthropic.com/v1/messages'),
          headers: {
            'x-api-key': dotenv.env['ANTHROPIC_API_KEY'] ?? '',
            'anthropic-version': '2023-06-01',
            'content-type': 'application/json',
          },
          body: jsonEncode({
            'model': 'claude-sonnet-4-6',
            'max_tokens': 512,
            'messages': [
              {'role': 'user', 'content': prompt},
            ],
          }),
        )
        .timeout(const Duration(seconds: 30));
  }

  static Future<http.Response> _sendImageRequest(
    File imageFile,
    String currentCountry,
    String homeCountry,
    bool sameCountry,
  ) async {
    final rawBytes = await imageFile.readAsBytes();
    final bytes = await compute(_resizeSync, rawBytes);
    final base64Image = base64Encode(bytes);

    final prompt = sameCountry
        ? 'Analyze this product image. The user is in $currentCountry (their home country).\n'
            'Respond ONLY with valid JSON in this exact format:\n'
            '{\n'
            '  "original_name": "product name in its original language",\n'
            '  "translated_name": "назва товару українською мовою",\n'
            '  "description": "короткий опис товару українською (1-2 речення)",\n'
            '  "analog_suggestion": null\n'
            '}\n'
            'If you cannot identify a product, use "Unknown product" for original_name. '
            'Do not include any text outside the JSON object.'
        : 'Analyze this product image. The product is from $currentCountry. '
            'The user is from $homeCountry and wants a locally available equivalent.\n'
            'Respond ONLY with valid JSON in this exact format:\n'
            '{\n'
            '  "original_name": "product name in its original language",\n'
            '  "translated_name": "назва товару українською мовою",\n'
            '  "description": "короткий опис товару українською (1-2 речення)",\n'
            '  "analog_suggestion": "name of equivalent product available in $homeCountry, or null if none"\n'
            '}\n'
            'If you cannot identify a product, use "Unknown product" for original_name. '
            'Do not include any text outside the JSON object.';

    return http
        .post(
          Uri.parse('https://api.anthropic.com/v1/messages'),
          headers: {
            'x-api-key': dotenv.env['ANTHROPIC_API_KEY'] ?? '',
            'anthropic-version': '2023-06-01',
            'content-type': 'application/json',
          },
          body: jsonEncode({
            'model': 'claude-sonnet-4-6',
            'max_tokens': 512,
            'messages': [
              {
                'role': 'user',
                'content': [
                  {
                    'type': 'image',
                    'source': {
                      'type': 'base64',
                      'media_type': _mediaType(imageFile.path),
                      'data': base64Image,
                    },
                  },
                  {'type': 'text', 'text': prompt},
                ],
              },
            ],
          }),
        )
        .timeout(const Duration(seconds: 60));
  }

  static ProductResult _parseResponse(http.Response response) {
    if (response.statusCode != 200) {
      throw HttpException('API error ${response.statusCode}: ${response.body}');
    }

    final envelope = jsonDecode(response.body) as Map<String, dynamic>;
    final contentList = envelope['content'] as List<dynamic>;
    final rawText =
        (contentList.first as Map<String, dynamic>)['text'] as String;

    // Strip markdown code fences Claude sometimes adds around JSON
    final cleaned = rawText
        .trim()
        .replaceAll(RegExp(r'^```(?:json)?\s*'), '')
        .replaceAll(RegExp(r'\s*```$'), '')
        .trim();

    final Map<String, dynamic> parsed;
    try {
      parsed = jsonDecode(cleaned) as Map<String, dynamic>;
    } catch (_) {
      throw const FormatException('Could not parse AI response as JSON');
    }

    String? analog = parsed['analog_suggestion'] as String?;
    if (analog != null && (analog.isEmpty || analog.toLowerCase() == 'null')) {
      analog = null;
    }

    return ProductResult(
      id: '${DateTime.now().millisecondsSinceEpoch}',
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

  static String _mediaType(String path) {
    final ext = path.toLowerCase().split('.').last;
    return switch (ext) {
      'png' => 'image/png',
      'gif' => 'image/gif',
      'webp' => 'image/webp',
      _ => 'image/jpeg',
    };
  }

  // Runs on a separate isolate via compute() to avoid blocking the UI.
  static Uint8List _resizeSync(Uint8List bytes) {
    const maxDimension = 1500;
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return bytes;
    final long = decoded.width > decoded.height ? decoded.width : decoded.height;
    if (long <= maxDimension) return bytes;
    final resized = decoded.width >= decoded.height
        ? img.copyResize(decoded, width: maxDimension)
        : img.copyResize(decoded, height: maxDimension);
    return img.encodeJpg(resized, quality: 85);
  }
}
