import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:strivo_app/app/app.dart';
import 'package:strivo_app/core/store.dart';
import 'package:strivo_app/core/theme.dart';
import 'package:strivo_app/data/catalog.dart';
import 'package:strivo_app/features/workout.dart';

void main() {
  testWidgets('splash appears before first-time onboarding', (tester) async {
    final store = StrivoStore();
    await tester.pumpWidget(StrivoApp(store: store));
    expect(find.text('Move. Grow. Thrive.'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1800));
    expect(find.text('Train Smarter'), findsOneWidget);
  });

  testWidgets('main tabs fit a compact phone', (tester) async {
    tester.view.physicalSize = const Size(320, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    final store = StrivoStore()
      ..seenOnboarding = true
      ..loggedIn = true
      ..setupDone = true;
    await tester.pumpWidget(StrivoApp(store: store));
    await tester.pump(const Duration(milliseconds: 1800));
    await tester.scrollUntilVisible(
      find.text('Rekomendasi'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Lihat detail'), findsWidgets);
    expect(find.byIcon(Icons.arrow_forward_rounded), findsWidgets);
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Workout').last);
    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsOneWidget);
    expect(tester.takeException(), isNull);
    for (final tab in ['Explore', 'Progress', 'Profile']) {
      await tester.tap(find.text(tab).last);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('workout timer pauses and a summary saves once', (tester) async {
    tester.view.physicalSize = const Size(320, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    final store = StrivoStore()
      ..seenOnboarding = true
      ..loggedIn = true
      ..setupDone = true;
    await tester.pumpWidget(StrivoApp(store: store));
    await tester.pump(const Duration(milliseconds: 1800));
    await tester.tap(find.text('Mulai Bergerak').first);
    await tester.pumpAndSettle();
    expect(find.text('Detail Program'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Lihat Persiapan & Mulai'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Lihat Persiapan & Mulai'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Mulai Sesi'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Mulai Sesi'));
    await tester.pump(const Duration(seconds: 2));
    await tester.scrollUntilVisible(
      find.text('Jeda'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Jeda'));
    await tester.pump();
    final paused = tester.widget<Text>(find.textContaining('s / 40s')).data;
    await tester.pump(const Duration(seconds: 2));
    expect(tester.widget<Text>(find.textContaining('s / 40s')).data, paused);
    await tester.tap(find.text('Lanjut'));
    await tester.pump(const Duration(seconds: 45));
    expect(find.text('40s / 40s'), findsOneWidget);
    expect(find.text('Timer selesai'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    expect(find.text('40s / 40s'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Istirahat kapan saja'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Istirahat kapan saja'));
    await tester.pump(const Duration(seconds: 31));
    expect(find.text('0s'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    expect(find.text('0s'), findsOneWidget);
    final addRest = tester.widget<OutlinedButton>(
      find.ancestor(
        of: find.text('+30 detik'),
        matching: find.byType(OutlinedButton),
      ),
    );
    expect(addRest.style?.foregroundColor?.resolve({}), S.white);
    await tester.tap(find.text('+30 detik'));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('29s'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.scrollUntilVisible(
      find.text('Akhiri sesi'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Akhiri sesi'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ya'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Simpan Aktivitas'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Simpan Aktivitas'));
    await tester.pumpAndSettle();
    expect(store.history.length, 1);
    expect(find.text('Tersimpan'), findsOneWidget);
  });

  testWidgets(
    'manual rest resumes the same exercise and previous is not double counted',
    (tester) async {
      final store = StrivoStore()
        ..seenOnboarding = true
        ..loggedIn = true
        ..setupDone = true;
      await tester.pumpWidget(StrivoApp(store: store));
      await tester.pump(const Duration(milliseconds: 1800));
      await tester.tap(find.text('Mulai Bergerak').first);
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Lihat Persiapan & Mulai'),
        300,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.tap(find.text('Lihat Persiapan & Mulai'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Mulai Sesi'),
        300,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.tap(find.text('Mulai Sesi'));
      await tester.pump(const Duration(seconds: 5));
      expect(find.text('5s / 40s'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Istirahat kapan saja'),
        300,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.tap(find.text('Istirahat kapan saja'));
      await tester.pump(const Duration(seconds: 2));
      await tester.scrollUntilVisible(
        find.text('Lanjut saat siap'),
        300,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.tap(find.text('Lanjut saat siap'));
      await tester.pump();
      expect(find.text('5s / 40s'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Selesai gerakan & lanjut'),
        300,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.tap(find.text('Selesai gerakan & lanjut'));
      await tester.pump(const Duration(seconds: 30));
      expect(find.text('0s'), findsOneWidget);
      await tester.tap(find.text('Lanjut saat siap'));
      await tester.pump();
      await tester.scrollUntilVisible(
        find.text('Sebelumnya'),
        300,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.tap(find.text('Sebelumnya'));
      await tester.pump();
      await tester.scrollUntilVisible(
        find.text('Selesai gerakan & lanjut'),
        300,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.tap(find.text('Selesai gerakan & lanjut'));
      await tester.pump();
      await tester.scrollUntilVisible(
        find.text('Akhiri sesi'),
        300,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.tap(find.text('Akhiri sesi'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Ya'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Simpan Aktivitas'),
        300,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.tap(find.text('Simpan Aktivitas'));
      await tester.pumpAndSettle();
      expect(store.history.single['completed'], 1);
    },
  );

  testWidgets('back during an active session asks before ending', (
    tester,
  ) async {
    final store = StrivoStore();
    await tester.pumpWidget(
      MaterialApp(
        theme: S.theme,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SessionPage(
                      store: store,
                      program: Catalog.programs.first,
                    ),
                  ),
                ),
                child: const Text('Buka sesi'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Buka sesi'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Mulai Sesi'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Mulai Sesi'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pageBack();
    await tester.pump();
    expect(find.text('Akhiri sesi?'), findsOneWidget);
    await tester.tap(find.text('Batal'));
    await tester.pump();
    expect(find.text('Sesi Aktif'), findsOneWidget);
    await tester.pageBack();
    await tester.pump();
    await tester.tap(find.text('Ya'));
    await tester.pumpAndSettle();
    expect(find.text('Ringkasan Sesi'), findsOneWidget);
  });
}
