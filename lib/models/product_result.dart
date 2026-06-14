class ProductResult {
  final String id;
  final String originalName;
  final String translatedName;
  final String description;
  final String? analogSuggestion;

  const ProductResult({
    required this.id,
    required this.originalName,
    required this.translatedName,
    required this.description,
    this.analogSuggestion,
  });

  factory ProductResult.fromJson(Map<String, dynamic> json) {
    return ProductResult(
      id: json['id'] as String,
      originalName: json['original_name'] as String,
      translatedName: json['translated_name'] as String,
      description: json['description'] as String,
      analogSuggestion: json['analog_suggestion'] as String?,
    );
  }
}
