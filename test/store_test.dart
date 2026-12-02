import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:strivo_app/core/store.dart';
import 'package:strivo_app/data/catalog.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('catalog meets linked demo data minimums', () {
    expect(Catalog.programs.length, greaterThanOrEqualTo(10));
    expect(Catalog.exercises.length, greaterThanOrEqualTo(20));
    expect(Catalog.articles.length, greaterThanOrEqualTo(8));
    expect(Catalog.challenges.length, greaterThanOrEqualTo(6));
    for (final program in Catalog.programs) {
      for (final id in program.exerciseIds) {
        expect(Catalog.exercises.any((e) => e.id == id), isTrue);
      }
    }
  });

  test('demo has fourteen days and a new user begins empty', () async {
    final fresh = StrivoStore();
    expect(fresh.history, isEmpty);
    final demo = StrivoStore();
    await demo.enableDemo();
    expect(demo.history.length + demo.plans.length, 14);
    await demo.resetDemo();
    expect(demo.history, isEmpty);
    expect(demo.plans, isEmpty);
  });

  test('a saved session cannot be duplicated', () async {
    final store = StrivoStore();
    await store.record('session-1', 'Mulai Bergerak', 120, 2, true);
    await store.record('session-1', 'Mulai Bergerak', 120, 2, true);
    expect(store.history.length, 1);
    expect(store.unlocked.contains('first'), isTrue);
  });

  test('deleted demo notifications remain empty after reloading', () async {
    const channel = MethodChannel('strivo/storage');
    String? stored;
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'read') return stored;
      if (call.method == 'write') {
        stored = (call.arguments as Map)['value'] as String;
        return null;
      }
      return null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final initial = StrivoStore();
    await initial.load();
    expect(initial.notices.length, 5);
    initial.notices.clear();
    await initial.save();
    final reopened = StrivoStore();
    await reopened.load();
    expect(reopened.notices, isEmpty);
  });
}
