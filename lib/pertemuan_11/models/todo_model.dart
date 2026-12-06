// ============================================
// TODO MODEL (Firestore)
// Pertemuan 11 - Cloud Database Firestore
// ============================================
//
// Model class untuk Todo dengan withConverter support.
// fromFirestore/toFirestore untuk type-safe Firestore operations.

import 'package:cloud_firestore/cloud_firestore.dart';

class Todo {
  final String? id;
  final String title;
  final String description;
  final bool done;
  final DateTime? createdAt;
  final String? userId;

  const Todo({
    this.id,
    required this.title,
    this.description = '',
    this.done = false,
    this.createdAt,
    this.userId,
  });

  /// Buat Todo dari Firestore DocumentSnapshot
  factory Todo.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    SnapshotOptions? options,
  ) {
    final data = snapshot.data()!;
    return Todo(
      id: snapshot.id,
      title: data['title'] as String? ?? '',
      description: data['description'] as String? ?? '',
      done: data['done'] as bool? ?? false,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
      userId: data['userId'] as String?,
    );
  }

  /// Konversi Todo ke Map untuk Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'description': description,
      'done': done,
      'createdAt': createdAt ?? FieldValue.serverTimestamp(),
      'userId': userId,
    };
  }

  /// CopyWith untuk membuat salinan dengan perubahan
  Todo copyWith({
    String? id,
    String? title,
    String? description,
    bool? done,
    DateTime? createdAt,
    String? userId,
  }) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      done: done ?? this.done,
      createdAt: createdAt ?? this.createdAt,
      userId: userId ?? this.userId,
    );
  }

  @override
  String toString() {
    return 'Todo(id: $id, title: $title, done: $done)';
  }
}

/// Extension untuk mendapatkan CollectionReference dengan converter
extension TodoCollection on FirebaseFirestore {
  /// Collection reference untuk todos milik user tertentu
  CollectionReference<Todo> todosRef(String userId) {
    return collection('users')
        .doc(userId)
        .collection('todos')
        .withConverter<Todo>(
          fromFirestore: Todo.fromFirestore,
          toFirestore: (todo, _) => todo.toFirestore(),
        );
  }

  /// Collection reference untuk todos publik (tanpa user)
  CollectionReference<Todo> publicTodosRef() {
    return collection('todos').withConverter<Todo>(
      fromFirestore: Todo.fromFirestore,
      toFirestore: (todo, _) => todo.toFirestore(),
    );
  }
}
