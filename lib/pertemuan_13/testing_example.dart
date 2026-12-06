// ============================================
// TESTING & DEBUGGING GUIDE
// Pertemuan 13 - Testing & Debugging Flutter
// ============================================
//
// Halaman ini menjelaskan cara melakukan:
// - Unit Testing
// - Widget Testing
// - Mocking dengan mocktail
// - Debugging tips

import 'package:flutter/material.dart';
import 'widgets/counter_widget.dart';
import 'models/calculator.dart';

class TestingExamplePage extends StatefulWidget {
  const TestingExamplePage({super.key});

  @override
  State<TestingExamplePage> createState() => _TestingExamplePageState();
}

class _TestingExamplePageState extends State<TestingExamplePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _calculator = Calculator();

  // Demo values
  double _num1 = 10;
  double _num2 = 5;
  String _result = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _calculate(String operation) {
    try {
      double result;
      switch (operation) {
        case '+':
          result = _calculator.add(_num1, _num2);
          break;
        case '-':
          result = _calculator.subtract(_num1, _num2);
          break;
        case '*':
          result = _calculator.multiply(_num1, _num2);
          break;
        case '/':
          result = _calculator.divide(_num1, _num2);
          break;
        default:
          return;
      }
      setState(() => _result = '$_num1 $operation $_num2 = $result');
    } catch (e) {
      setState(() => _result = 'Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Testing & Debugging'),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'Unit Test'),
            Tab(text: 'Widget Test'),
            Tab(text: 'Mock Test'),
            Tab(text: 'Debug Tips'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildUnitTestTab(),
          _buildWidgetTestTab(),
          _buildMockTestTab(),
          _buildDebugTipsTab(),
        ],
      ),
    );
  }

  Widget _buildUnitTestTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Info Card
          Card(
            color: Colors.blue[50],
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.science, color: Colors.blue),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Unit Test menguji fungsi/method secara terisolasi '
                      'tanpa UI. Jalankan: flutter test',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Live Demo Calculator
          const Text(
            'Demo Calculator (untuk Unit Test)',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration:
                              const InputDecoration(labelText: 'Angka 1'),
                          keyboardType: TextInputType.number,
                          onChanged: (v) =>
                              _num1 = double.tryParse(v) ?? _num1,
                          controller: TextEditingController(text: '$_num1'),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextField(
                          decoration:
                              const InputDecoration(labelText: 'Angka 2'),
                          keyboardType: TextInputType.number,
                          onChanged: (v) =>
                              _num2 = double.tryParse(v) ?? _num2,
                          controller: TextEditingController(text: '$_num2'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: () => _calculate('+'),
                        child: const Text('+'),
                      ),
                      ElevatedButton(
                        onPressed: () => _calculate('-'),
                        child: const Text('-'),
                      ),
                      ElevatedButton(
                        onPressed: () => _calculate('*'),
                        child: const Text('×'),
                      ),
                      ElevatedButton(
                        onPressed: () => _calculate('/'),
                        child: const Text('÷'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _result.isEmpty ? 'Hasil akan muncul di sini' : _result,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: _result.startsWith('Error')
                          ? Colors.red
                          : Colors.green,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Code Example
          _buildCodeSection('Contoh Unit Test', '''
// test/calculator_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:umt_class/pertemuan_13/models/calculator.dart';

void main() {
  late Calculator calculator;

  setUp(() {
    calculator = Calculator();
  });

  group('Calculator', () {
    test('add() menambahkan dua angka', () {
      expect(calculator.add(2, 3), equals(5));
      expect(calculator.add(-1, 1), equals(0));
      expect(calculator.add(0.1, 0.2), closeTo(0.3, 0.001));
    });

    test('subtract() mengurangkan dua angka', () {
      expect(calculator.subtract(5, 3), equals(2));
      expect(calculator.subtract(1, 5), equals(-4));
    });

    test('multiply() mengalikan dua angka', () {
      expect(calculator.multiply(3, 4), equals(12));
      expect(calculator.multiply(-2, 3), equals(-6));
    });

    test('divide() membagi dua angka', () {
      expect(calculator.divide(10, 2), equals(5));
      expect(calculator.divide(7, 2), equals(3.5));
    });

    test('divide() throws error jika dibagi nol', () {
      expect(
        () => calculator.divide(10, 0),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('isPrime() mengecek bilangan prima', () {
      expect(calculator.isPrime(2), isTrue);
      expect(calculator.isPrime(7), isTrue);
      expect(calculator.isPrime(4), isFalse);
      expect(calculator.isPrime(1), isFalse);
    });

    test('factorial() menghitung faktorial', () {
      expect(calculator.factorial(0), equals(1));
      expect(calculator.factorial(5), equals(120));
    });
  });
}

// Jalankan: flutter test test/calculator_test.dart'''),
        ],
      ),
    );
  }

  Widget _buildWidgetTestTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Info Card
          Card(
            color: Colors.green[50],
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.widgets, color: Colors.green),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Widget Test menguji UI widget: render, interaction, state. '
                      'Gunakan WidgetTester untuk simulasi.',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Live Demo Counter
          const Text(
            'Demo Counter Widget (untuk Widget Test)',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const CounterWidget(
            initialValue: 0,
            minValue: 0,
            maxValue: 10,
          ),

          const SizedBox(height: 24),

          // Code Example
          _buildCodeSection('Contoh Widget Test', '''
// test/counter_widget_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:umt_class/pertemuan_13/widgets/counter_widget.dart';

void main() {
  group('CounterWidget', () {
    testWidgets('menampilkan nilai awal', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: CounterWidget(initialValue: 5)),
        ),
      );

      // Cari widget dengan Key
      expect(find.byKey(const Key('counter_value')), findsOneWidget);
      expect(find.text('5'), findsOneWidget);
    });

    testWidgets('increment menambah counter', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: CounterWidget()),
        ),
      );

      // Tap tombol increment
      await tester.tap(find.byKey(const Key('increment_button')));
      await tester.pump();

      expect(find.text('1'), findsOneWidget);
    });

    testWidgets('decrement mengurangi counter', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: CounterWidget(initialValue: 5)),
        ),
      );

      await tester.tap(find.byKey(const Key('decrement_button')));
      await tester.pump();

      expect(find.text('4'), findsOneWidget);
    });

    testWidgets('tidak bisa melebihi maxValue', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CounterWidget(initialValue: 10, maxValue: 10),
          ),
        ),
      );

      // Tombol increment seharusnya disabled
      final button = tester.widget<IconButton>(
        find.byKey(const Key('increment_button')),
      );
      expect(button.onPressed, isNull);
    });

    testWidgets('reset mengembalikan ke nilai awal', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: CounterWidget(initialValue: 5)),
        ),
      );

      // Increment dulu
      await tester.tap(find.byKey(const Key('increment_button')));
      await tester.pump();
      expect(find.text('6'), findsOneWidget);

      // Reset
      await tester.tap(find.byKey(const Key('reset_button')));
      await tester.pump();
      expect(find.text('5'), findsOneWidget);
    });

    testWidgets('callback dipanggil saat nilai berubah', (tester) async {
      int? changedValue;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CounterWidget(
              onChanged: (value) => changedValue = value,
            ),
          ),
        ),
      );

      await tester.tap(find.byKey(const Key('increment_button')));
      await tester.pump();

      expect(changedValue, equals(1));
    });
  });
}

// Jalankan: flutter test test/counter_widget_test.dart'''),
        ],
      ),
    );
  }

  Widget _buildMockTestTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Info Card
          Card(
            color: Colors.orange[50],
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.extension, color: Colors.orange),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Mock Testing menggunakan objek palsu untuk '
                      'mengisolasi unit yang diuji dari dependency-nya.',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Code Example
          _buildCodeSection('Contoh Mock dengan Mocktail', '''
// test/user_service_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:umt_class/pertemuan_13/services/user_repository.dart';

// 1. Buat Mock class
class MockUserRepository extends Mock implements UserRepository {}

// 2. Register fallback untuk custom types (di setUpAll)
class FakeUser extends Fake implements User {}

void main() {
  late MockUserRepository mockRepository;
  late UserService userService;

  setUpAll(() {
    registerFallbackValue(FakeUser());
  });

  setUp(() {
    mockRepository = MockUserRepository();
    userService = UserService(mockRepository);
  });

  group('UserService', () {
    test('getActiveUsers mengembalikan hanya user aktif', () async {
      // Arrange - setup mock behavior
      final users = [
        const User(id: '1', name: 'Alice', email: 'a@a.com', isActive: true),
        const User(id: '2', name: 'Bob', email: 'b@b.com', isActive: false),
        const User(id: '3', name: 'Charlie', email: 'c@c.com', isActive: true),
      ];
      when(() => mockRepository.getAll()).thenAnswer((_) async => users);

      // Act
      final result = await userService.getActiveUsers();

      // Assert
      expect(result.length, equals(2));
      expect(result.every((u) => u.isActive), isTrue);
      verify(() => mockRepository.getAll()).called(1);
    });

    test('registerUser membuat user baru', () async {
      // Arrange
      when(() => mockRepository.create(any())).thenAnswer(
        (invocation) async => invocation.positionalArguments[0] as User,
      );

      // Act
      final result = await userService.registerUser(
        name: 'Test User',
        email: 'test@test.com',
      );

      // Assert
      expect(result.name, equals('Test User'));
      expect(result.email, equals('test@test.com'));
      verify(() => mockRepository.create(any())).called(1);
    });

    test('registerUser throws error jika nama kosong', () async {
      // Act & Assert
      expect(
        () => userService.registerUser(name: '', email: 'test@test.com'),
        throwsA(isA<ArgumentError>()),
      );

      // Verify repository tidak dipanggil
      verifyNever(() => mockRepository.create(any()));
    });

    test('registerUser throws error jika email invalid', () async {
      expect(
        () => userService.registerUser(name: 'Test', email: 'invalid'),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('deactivateUser menonaktifkan user', () async {
      // Arrange
      const user = User(id: '1', name: 'Test', email: 't@t.com', isActive: true);
      when(() => mockRepository.getById('1')).thenAnswer((_) async => user);
      when(() => mockRepository.update(any())).thenAnswer(
        (inv) async => inv.positionalArguments[0] as User,
      );

      // Act
      final result = await userService.deactivateUser('1');

      // Assert
      expect(result.isActive, isFalse);
      verify(() => mockRepository.getById('1')).called(1);
      verify(() => mockRepository.update(any())).called(1);
    });

    test('deactivateUser throws jika user tidak ada', () async {
      when(() => mockRepository.getById('999')).thenAnswer((_) async => null);

      expect(
        () => userService.deactivateUser('999'),
        throwsA(isA<RepositoryException>()),
      );
    });
  });
}

// Jalankan: flutter test test/user_service_test.dart'''),
        ],
      ),
    );
  }

  Widget _buildDebugTipsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Info Card
          Card(
            color: Colors.purple[50],
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.bug_report, color: Colors.purple),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Tips debugging untuk menemukan dan memperbaiki bug '
                      'di aplikasi Flutter.',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Debug Tips
          _buildTipCard(
            '1. Print & debugPrint',
            'Gunakan debugPrint() untuk output yang lebih terkontrol '
                '(tidak dipotong dan throttled)',
            '''debugPrint('User: \$user');
debugPrint('List: \${users.map((u) => u.name)}');''',
          ),

          _buildTipCard(
            '2. assert()',
            'Validasi kondisi saat development (tidak aktif di production)',
            '''void setAge(int age) {
  assert(age >= 0, 'Age tidak boleh negatif');
  _age = age;
}''',
          ),

          _buildTipCard(
            '3. Flutter DevTools',
            'Jalankan flutter run dan tekan "d" untuk DevTools',
            '''// Widget Inspector - lihat widget tree
// Performance - ukur frame time
// Memory - monitor memory usage
// Network - lihat HTTP requests
// Logging - lihat semua logs''',
          ),

          _buildTipCard(
            '4. Breakpoints',
            'Set breakpoint di IDE (klik di gutter kiri)',
            '''// VS Code: F5 untuk start debugging
// Android Studio: Shift+F9
//
// Di breakpoint bisa:
// - Inspect variables
// - Step over/into/out
// - Evaluate expressions''',
          ),

          _buildTipCard(
            '5. Error Handling',
            'Tangkap error dengan try-catch dan FlutterError',
            '''try {
  await riskyOperation();
} catch (e, stackTrace) {
  debugPrint('Error: \$e');
  debugPrint('Stack: \$stackTrace');
}

// Global error handler
FlutterError.onError = (details) {
  debugPrint('Flutter Error: \${details.exception}');
};''',
          ),

          _buildTipCard(
            '6. Widget Keys',
            'Gunakan Key untuk debug rebuild issues',
            '''// Untuk debug rebuild
class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    debugPrint('MyWidget rebuild');
    return Container();
  }
}''',
          ),

          _buildTipCard(
            '7. Performance Overlay',
            'Aktifkan overlay untuk monitor performa',
            '''MaterialApp(
  showPerformanceOverlay: true,
  // Atau tekan P saat flutter run
)''',
          ),

          const SizedBox(height: 24),

          // Run Test Commands
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Command Testing',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _buildCommandRow('flutter test', 'Jalankan semua test'),
                  _buildCommandRow(
                      'flutter test test/file.dart', 'Test file spesifik'),
                  _buildCommandRow('flutter test --coverage', 'Generate coverage'),
                  _buildCommandRow(
                      'flutter test --reporter expanded', 'Output detail'),
                  _buildCommandRow(
                      'flutter test --name "test name"', 'Test spesifik'),
                ],
              ),
            ),
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildCodeSection(String title, String code) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.blueGrey,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(8),
          ),
          child: SelectableText(
            code,
            style: const TextStyle(
              fontFamily: 'monospace',
              fontSize: 11,
              color: Colors.cyanAccent,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTipCard(String title, String description, String code) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: TextStyle(color: Colors.grey[700], fontSize: 13),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(6),
              ),
              child: SelectableText(
                code,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 11,
                  color: Colors.lightGreenAccent,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCommandRow(String command, String desc) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                command,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 2,
            child: Text(
              desc,
              style: TextStyle(fontSize: 12, color: Colors.grey[700]),
            ),
          ),
        ],
      ),
    );
  }
}
