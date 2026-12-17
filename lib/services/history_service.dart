import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import '../models/history_entry.dart';
import '../models/product_result.dart';

class HistoryService {
  static const _boxName = 'history';

  static Box<HistoryEntry> get _box => Hive.box<HistoryEntry>(_boxName);

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(HistoryEntryAdapter());
    await Hive.openBox<HistoryEntry>(_boxName);
  }

  static const int feedbackCorrect = 0;
  static const int feedbackAlmost = 1;
  static const int feedbackWrong = 2;

  static Future<HistoryEntry> save(ProductResult result, File imageFile) async {
    final dir = await getApplicationDocumentsDirectory();
    final thumbDir = Directory('${dir.path}/thumbs');
    await thumbDir.create(recursive: true);
    final thumbPath = '${thumbDir.path}/${result.id}.jpg';

    final rawBytes = await imageFile.readAsBytes();
    final thumbBytes = await compute(_makeThumbnail, rawBytes);
    await File(thumbPath).writeAsBytes(thumbBytes);

    final entry = HistoryEntry(
      id: result.id,
      originalName: result.originalName,
      translatedName: result.translatedName,
      description: result.description,
      analogSuggestions: result.analogSuggestions,
      imagePath: thumbPath,
      timestamp: DateTime.now(),
    );
    await _box.add(entry);
    return entry;
  }

  static Future<void> setFeedback(HistoryEntry entry, int feedback) async {
    entry.feedback = feedback;
    await entry.save();
  }

  static List<HistoryEntry> getAll() =>
      _box.values.toList().reversed.toList();

  static Future<void> delete(HistoryEntry entry) async {
    final file = File(entry.imagePath);
    if (await file.exists()) await file.delete();
    await entry.delete();
  }

  static Future<void> clearAll() async {
    for (final entry in _box.values.toList()) {
      final file = File(entry.imagePath);
      if (await file.exists()) await file.delete();
    }
    await _box.clear();
  }

  static Uint8List _makeThumbnail(Uint8List bytes) {
    const size = 300;
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return bytes;
    final resized = decoded.width >= decoded.height
        ? img.copyResize(decoded, width: size)
        : img.copyResize(decoded, height: size);
    return img.encodeJpg(resized, quality: 80);
  }
}
