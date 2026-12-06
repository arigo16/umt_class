// ============================================
// CLOUD FIRESTORE EXAMPLE
// Pertemuan 11 - Cloud Database Firestore
// ============================================
//
// Contoh implementasi Cloud Firestore:
// - CRUD Operations (add, get, update, delete)
// - Realtime Listener dengan StreamBuilder
// - Query dengan filter dan orderBy
// - withConverter untuk type-safety
//
// CATATAN: Untuk menjalankan contoh ini, Anda perlu:
// 1. Setup Firebase project (lihat Pertemuan 10)
// 2. Enable Cloud Firestore di Firebase Console
// 3. Set Security Rules (test mode atau production)

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'models/todo_model.dart';

class FirestoreExamplePage extends StatefulWidget {
  const FirestoreExamplePage({super.key});

  @override
  State<FirestoreExamplePage> createState() => _FirestoreExamplePageState();
}

class _FirestoreExamplePageState extends State<FirestoreExamplePage> {
  final _db = FirebaseFirestore.instance;
  late final Stream<QuerySnapshot<Todo>> _todosStream;
  bool _isFirebaseReady = false;
  String? _errorMessage;
  String? _userId;

  @override
  void initState() {
    super.initState();
    _initFirestore();
  }

  void _initFirestore() {
    try {
      _userId = FirebaseAuth.instance.currentUser?.uid;

      // Gunakan public todos jika tidak login
      if (_userId != null) {
        _todosStream = _db
            .todosRef(_userId!)
            .orderBy('createdAt', descending: true)
            .snapshots();
      } else {
        _todosStream = _db
            .publicTodosRef()
            .orderBy('createdAt', descending: true)
            .limit(50)
            .snapshots();
      }

      setState(() => _isFirebaseReady = true);
    } catch (e) {
      setState(() => _errorMessage = 'Firestore belum dikonfigurasi: $e');
    }
  }

  Future<void> _addTodo() async {
    final titleController = TextEditingController();
    final descController = TextEditingController();

    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tambah Todo'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Judul',
                border: OutlineInputBorder(),
              ),
              autofocus: true,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: descController,
              decoration: const InputDecoration(
                labelText: 'Deskripsi (opsional)',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Tambah'),
          ),
        ],
      ),
    );

    if (result != true || titleController.text.isEmpty) return;

    try {
      final todo = Todo(
        title: titleController.text,
        description: descController.text,
        userId: _userId,
      );

      if (_userId != null) {
        await _db.todosRef(_userId!).add(todo);
      } else {
        await _db.publicTodosRef().add(todo);
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Todo ditambahkan!')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  Future<void> _toggleTodo(Todo todo) async {
    try {
      if (_userId != null) {
        await _db.todosRef(_userId!).doc(todo.id).update({'done': !todo.done});
      } else {
        await _db.publicTodosRef().doc(todo.id).update({'done': !todo.done});
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  Future<void> _editTodo(Todo todo) async {
    final titleController = TextEditingController(text: todo.title);
    final descController = TextEditingController(text: todo.description);

    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Todo'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Judul',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: descController,
              decoration: const InputDecoration(
                labelText: 'Deskripsi',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );

    if (result != true) return;

    try {
      if (_userId != null) {
        await _db.todosRef(_userId!).doc(todo.id).update({
          'title': titleController.text,
          'description': descController.text,
        });
      } else {
        await _db.publicTodosRef().doc(todo.id).update({
          'title': titleController.text,
          'description': descController.text,
        });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  Future<void> _deleteTodo(Todo todo) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Todo?'),
        content: Text('Hapus "${todo.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      if (_userId != null) {
        await _db.todosRef(_userId!).doc(todo.id).delete();
      } else {
        await _db.publicTodosRef().doc(todo.id).delete();
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_errorMessage != null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Cloud Firestore'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: _buildSetupGuide(),
      );
    }

    if (!_isFirebaseReady) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Cloud Firestore'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cloud Firestore'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addTodo,
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Column(
        children: [
          // Info Card
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue[200]!),
            ),
            child: Row(
              children: [
                Icon(
                  _userId != null ? Icons.person : Icons.public,
                  color: Colors.blue,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _userId != null
                        ? 'Data tersimpan di: users/$_userId/todos'
                        : 'Mode publik (tanpa login). Data tersimpan di: todos',
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
              ],
            ),
          ),

          // Realtime Todos List
          Expanded(
            child: StreamBuilder<QuerySnapshot<Todo>>(
              stream: _todosStream,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error, size: 64, color: Colors.red),
                        const SizedBox(height: 16),
                        Text('Error: ${snapshot.error}'),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: _initFirestore,
                          child: const Text('Coba Lagi'),
                        ),
                      ],
                    ),
                  );
                }

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final docs = snapshot.data?.docs ?? [];

                if (docs.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.cloud_off, size: 64, color: Colors.grey[300]),
                        const SizedBox(height: 16),
                        Text(
                          'Belum ada todo',
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Tap + untuk menambah',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final todo = docs[index].data();
                    return _buildTodoCard(todo);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTodoCard(Todo todo) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => _editTodo(todo),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Checkbox
              Checkbox(
                value: todo.done,
                onChanged: (_) => _toggleTodo(todo),
                activeColor: Colors.blue,
              ),

              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      todo.title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        decoration:
                            todo.done ? TextDecoration.lineThrough : null,
                        color: todo.done ? Colors.grey : null,
                      ),
                    ),
                    if (todo.description.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        todo.description,
                        style: TextStyle(
                          color: Colors.grey[600],
                          decoration:
                              todo.done ? TextDecoration.lineThrough : null,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    if (todo.createdAt != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        _formatDate(todo.createdAt!),
                        style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                      ),
                    ],
                  ],
                ),
              ),

              // Delete Button
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => _deleteTodo(todo),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  Widget _buildSetupGuide() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            color: Colors.blue[50],
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.cloud, color: Colors.blue, size: 32),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Cloud Firestore belum dikonfigurasi.\n'
                      'Pastikan Firebase sudah di-setup (Pertemuan 10).',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Setup Cloud Firestore',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _buildStep(
            1,
            'Buka Firebase Console',
            'Build → Firestore Database → Create database',
          ),
          _buildStep(
            2,
            'Pilih Lokasi Server',
            'asia-southeast2 (Jakarta) - tidak bisa diubah setelah dibuat',
          ),
          _buildStep(
            3,
            'Set Security Rules',
            'Production mode (semua ditolak) atau Test mode (terbuka sementara)',
          ),
          _buildStep(
            4,
            'Tambah Package',
            'flutter pub add cloud_firestore',
          ),
          const SizedBox(height: 24),
          const Text(
            'Contoh Security Rules',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(8),
            ),
            child: const SelectableText(
              '''rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // User hanya bisa akses data miliknya
    match /users/{userId}/todos/{todoId} {
      allow read, write: if request.auth != null
                         && request.auth.uid == userId;
    }

    // Todos publik bisa dibaca siapa saja
    match /todos/{todoId} {
      allow read: if true;
      allow write: if request.auth != null;
    }
  }
}''',
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 11,
                color: Colors.lightBlueAccent,
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Contoh CRUD',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(8),
            ),
            child: const SelectableText(
              '''final db = FirebaseFirestore.instance;

// CREATE (ID otomatis)
await db.collection('todos').add({
  'title': 'Belajar Firestore',
  'done': false,
  'createdAt': FieldValue.serverTimestamp(),
});

// READ (sekali)
final snap = await db.collection('todos').get();
for (final doc in snap.docs) {
  print('\${doc.id} => \${doc.data()}');
}

// READ (realtime)
db.collection('todos').snapshots().listen((snap) {
  for (final doc in snap.docs) {
    print(doc.data());
  }
});

// UPDATE
await db.collection('todos').doc(id).update({
  'done': true,
});

// DELETE
await db.collection('todos').doc(id).delete();''',
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 11,
                color: Colors.lightBlueAccent,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep(int number, String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Text(
                '$number',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
