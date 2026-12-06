// ============================================
// HANDPHONE MODEL
// Pertemuan 07 - REST API & JSON Parsing
// ============================================
//
// Model class untuk data Handphone dari API.
// Struktur data: id, name, color_id

/// Model class untuk Handphone
class Handphone {
  final int? id;
  final String name;
  final int colorId;

  Handphone({
    this.id,
    required this.name,
    required this.colorId,
  });

  /// Factory constructor untuk parsing JSON ke object
  factory Handphone.fromJson(Map<String, dynamic> json) {
    return Handphone(
      id: json['id'] as int?,
      name: json['name'] as String? ?? '',
      colorId: json['color_id'] as int? ?? 0,
    );
  }

  /// Konversi object ke JSON untuk request body
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      'name': name,
      'color_id': colorId,
    };
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  /// Copy dengan nilai baru
  Handphone copyWith({
    int? id,
    String? name,
    int? colorId,
  }) {
    return Handphone(
      id: id ?? this.id,
      name: name ?? this.name,
      colorId: colorId ?? this.colorId,
    );
  }

  @override
  String toString() {
    return 'Handphone(id: $id, name: $name, colorId: $colorId)';
  }
}
