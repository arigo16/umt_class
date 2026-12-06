// ============================================
// COLOR MODEL
// Pertemuan 07 - REST API & JSON Parsing
// ============================================
//
// Model class untuk data Color dari API.
// Struktur data: id, name

/// Model class untuk Color
class ColorModel {
  final int? id;
  final String name;

  ColorModel({
    this.id,
    required this.name,
  });

  /// Factory constructor untuk parsing JSON ke object
  factory ColorModel.fromJson(Map<String, dynamic> json) {
    return ColorModel(
      id: json['id'] as int?,
      name: json['name'] as String? ?? '',
    );
  }

  /// Konversi object ke JSON untuk request body
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      'name': name,
    };
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  /// Copy dengan nilai baru
  ColorModel copyWith({
    int? id,
    String? name,
  }) {
    return ColorModel(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  @override
  String toString() {
    return 'ColorModel(id: $id, name: $name)';
  }
}
