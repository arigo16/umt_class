// ============================================
// COUNTER WIDGET TEST
// Pertemuan 13 - Testing & Debugging
// ============================================
//
// Contoh widget test untuk CounterWidget.
// Jalankan: flutter test test/counter_widget_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:umt_class/pertemuan_13/widgets/counter_widget.dart';

void main() {
  group('CounterWidget', () {
    testWidgets('menampilkan nilai awal 0 secara default', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: CounterWidget()),
        ),
      );

      expect(find.byKey(const Key('counter_value')), findsOneWidget);
      expect(find.text('0'), findsOneWidget);
    });

    testWidgets('menampilkan nilai awal custom', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: CounterWidget(initialValue: 5)),
        ),
      );

      expect(find.text('5'), findsOneWidget);
    });

    testWidgets('increment menambah counter', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: CounterWidget()),
        ),
      );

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

    testWidgets('tidak bisa kurang dari minValue', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CounterWidget(initialValue: 0, minValue: 0),
          ),
        ),
      );

      // Tombol decrement seharusnya disabled
      final button = tester.widget<IconButton>(
        find.byKey(const Key('decrement_button')),
      );
      expect(button.onPressed, isNull);

      // Counter tetap 0
      expect(find.text('0'), findsOneWidget);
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

    testWidgets('callback onChanged dipanggil saat increment', (tester) async {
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

    testWidgets('callback onChanged dipanggil saat decrement', (tester) async {
      int? changedValue;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CounterWidget(
              initialValue: 5,
              onChanged: (value) => changedValue = value,
            ),
          ),
        ),
      );

      await tester.tap(find.byKey(const Key('decrement_button')));
      await tester.pump();

      expect(changedValue, equals(4));
    });

    testWidgets('callback onChanged dipanggil saat reset', (tester) async {
      int? changedValue;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CounterWidget(
              initialValue: 5,
              onChanged: (value) => changedValue = value,
            ),
          ),
        ),
      );

      // Increment dulu
      await tester.tap(find.byKey(const Key('increment_button')));
      await tester.pump();

      // Reset
      await tester.tap(find.byKey(const Key('reset_button')));
      await tester.pump();

      expect(changedValue, equals(5));
    });

    testWidgets('menampilkan range min/max', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CounterWidget(minValue: 0, maxValue: 100),
          ),
        ),
      );

      expect(find.text('Min: 0 | Max: 100'), findsOneWidget);
    });

    testWidgets('multiple increment bekerja dengan benar', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: CounterWidget()),
        ),
      );

      // Tap increment 5 kali
      for (int i = 0; i < 5; i++) {
        await tester.tap(find.byKey(const Key('increment_button')));
        await tester.pump();
      }

      expect(find.text('5'), findsOneWidget);
    });
  });

  group('ValidatedInputWidget', () {
    testWidgets('menampilkan label', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ValidatedInputWidget(label: 'Email'),
          ),
        ),
      );

      expect(find.text('Email'), findsOneWidget);
    });

    testWidgets('input text bisa diisi', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ValidatedInputWidget(label: 'Name'),
          ),
        ),
      );

      await tester.enterText(find.byKey(const Key('input_field')), 'John');
      await tester.pump();

      expect(find.text('John'), findsOneWidget);
    });

    testWidgets('validator menampilkan error', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ValidatedInputWidget(
              label: 'Email',
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Email wajib diisi';
                }
                return null;
              },
            ),
          ),
        ),
      );

      // Submit tanpa isi
      await tester.tap(find.byKey(const Key('submit_button')));
      await tester.pump();

      expect(find.text('Email wajib diisi'), findsOneWidget);
    });

    testWidgets('onSubmit dipanggil saat valid', (tester) async {
      String? submittedValue;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ValidatedInputWidget(
              label: 'Name',
              onSubmit: (value) => submittedValue = value,
            ),
          ),
        ),
      );

      await tester.enterText(find.byKey(const Key('input_field')), 'John');
      await tester.tap(find.byKey(const Key('submit_button')));
      await tester.pump();

      expect(submittedValue, equals('John'));
    });
  });
}
