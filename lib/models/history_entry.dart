import 'package:hive/hive.dart';
import 'product_result.dart';

part 'history_entry.g.dart';

@HiveType(typeId: 0)
class HistoryEntry extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String originalName;

  @HiveField(2)
  final String translatedName;

  @HiveField(3)
  final String description;

  @HiveField(4)
  final List<String> analogSuggestions;

  @HiveField(5)
  final String imagePath;

  @HiveField(6)
  final DateTime timestamp;

  @HiveField(7)
  int? feedback;

  HistoryEntry({
    required this.id,
    required this.originalName,
    required this.translatedName,
    required this.description,
    this.analogSuggestions = const [],
    required this.imagePath,
    required this.timestamp,
  });

  ProductResult toProductResult() => ProductResult(
        id: id,
        originalName: originalName,
        translatedName: translatedName,
        description: description,
        analogSuggestions: analogSuggestions,
      );
}
