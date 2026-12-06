// ============================================
// NOTE MODEL
// Pertemuan 09 - Local Persistence Flutter
// ============================================
//
// Model class untuk Note dengan toMap/fromMap
// Digunakan oleh SQLite (sqflite)

class Note {
  final int? id;
  final String title;
  final String content;
  final DateTime createdAt;
  final bool isPinned;

  const Note({
    this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    this.isPinned = false,
  });

  /// Konversi Note ke Map (untuk insert/update SQLite)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'createdAt': createdAt.toIso8601String(),
      'isPinned': isPinned ? 1 : 0,
    };
  }

  /// Buat Note dari Map (hasil query SQLite)
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'] as int?,
      title: map['title'] as String,
      content: map['content'] as String? ?? '',
      createdAt: DateTime.parse(map['createdAt'] as String),
      isPinned: (map['isPinned'] as int?) == 1,
    );
  }

  /// CopyWith untuk membuat salinan dengan perubahan
  Note copyWith({
    int? id,
    String? title,
    String? content,
    DateTime? createdAt,
    bool? isPinned,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      isPinned: isPinned ?? this.isPinned,
    );
  }

  @override
  String toString() {
    return 'Note(id: $id, title: $title, isPinned: $isPinned)';
  }
}
