import 'package:flutter/material.dart';

// Import halaman navigasi UMT Class
import 'app.dart';

void main() {
  // Jalankan DefaultFlutterApp (halaman awal + tombol ke menu materi)
  runApp(const DefaultFlutterApp());
}

// ============================================
// DEFAULT FLUTTER APP (Contoh Project Baru)
// ============================================
// Kode di bawah ini adalah contoh default saat pertama kali
// membuat project Flutter. Disimpan sebagai referensi.

class DefaultFlutterApp extends StatelessWidget {
  const DefaultFlutterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            // const SizedBox(height: 32),
            // // Tombol ke Menu Materi Pertemuan
            // ElevatedButton.icon(
            //   onPressed: () {
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(builder: (context) => const HomePage()),
            //     );
            //   },
            //   icon: const Icon(Icons.menu_book),
            //   label: const Text('Lihat Materi Pertemuan'),
            //   style: ElevatedButton.styleFrom(
            //     padding: const EdgeInsets.symmetric(
            //       horizontal: 24,
            //       vertical: 12,
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
