class ProductResult {
  final String id;
  final bool isProduct;
  final String originalName;
  final String translatedName;
  final String description;
  final List<String> analogSuggestions;

  const ProductResult({
    required this.id,
    this.isProduct = true,
    required this.originalName,
    required this.translatedName,
    required this.description,
    this.analogSuggestions = const [],
  });

  factory ProductResult.fromJson(Map<String, dynamic> json) {
    return ProductResult(
      id: json['id'] as String,
      isProduct: json['is_product'] as bool? ?? true,
      originalName: json['original_name'] as String,
      translatedName: json['translated_name'] as String,
      description: json['description'] as String,
      analogSuggestions: parseAnalogs(json),
    );
  }

  /// Reads the `analog_suggestions` array, falling back to the legacy
  /// `analog_suggestion` string so older payloads still render.
  static List<String> parseAnalogs(Map<String, dynamic> json) {
    final raw = json['analog_suggestions'];
    if (raw is List) {
      return raw
          .map((e) => e?.toString().trim() ?? '')
          .where((e) => e.isNotEmpty && e.toLowerCase() != 'null')
          .toList();
    }
    final legacy = json['analog_suggestion'] as String?;
    if (legacy == null ||
        legacy.trim().isEmpty ||
        legacy.toLowerCase() == 'null') {
      return const [];
    }
    return [legacy.trim()];
  }
}
