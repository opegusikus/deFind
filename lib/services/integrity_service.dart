import 'dart:convert';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class IntegrityService {
  static const _channel = MethodChannel('com.oochandev.defind/integrity');

  // Set to true once the app is enrolled in Google Play Console
  static const _enabled = false;

  static Future<String?> getToken() async {
    if (!_enabled || kDebugMode) return null;
    try {
      final nonce = _nonce();
      return await _channel.invokeMethod<String>('getIntegrityToken', {'nonce': nonce});
    } on PlatformException catch (e) {
      debugPrint('[integrity] ${e.code}: ${e.message}');
      return null;
    } catch (e) {
      debugPrint('[integrity] $e');
      return null;
    }
  }

  static String _nonce() {
    final bytes = List<int>.generate(24, (_) => Random.secure().nextInt(256));
    return base64Url.encode(bytes);
  }
}
