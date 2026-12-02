import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class StrivoStore extends ChangeNotifier {
  static const _key = 'strivo_state_v1';
  static const _channel = MethodChannel('strivo/storage');
  String? storageError;
  bool seenOnboarding = false,
      loggedIn = false,
      setupDone = false,
      demoMode = false;
  bool rememberLogin = true;
  bool notificationsOn = true, soundOn = false, reducedMotion = false;
  String name = 'Pengguna STRIVO', email = '', experience = 'Beginner';
  String preference = 'General Fitness',
      goal = 'Stay Active',
      equipment = 'No Equipment';
  final List<Map<String, dynamic>> history = [];
  final List<Map<String, dynamic>> plans = [];
  final Set<String> bookmarks = {}, completedChallenges = {}, unlocked = {};
  final List<Map<String, dynamic>> notices = [];

  Future<void> load() async {
    String? raw;
    try {
      raw = await _channel.invokeMethod<String>('read', {'key': _key});
    } on MissingPluginException {
      raw = null;
    } on PlatformException {
      storageError = 'Data lokal belum dapat dibaca.';
    }
    var seedNotices = raw == null;
    if (raw != null) {
      try {
        final data = jsonDecode(raw) as Map<String, dynamic>;
        seedNotices = !data.containsKey('notices');
        seenOnboarding = data['seenOnboarding'] == true;
        rememberLogin = data['rememberLogin'] != false;
        loggedIn = data['loggedIn'] == true && rememberLogin;
        setupDone = data['setupDone'] == true;
        demoMode = data['demoMode'] == true;
        notificationsOn = data['notificationsOn'] != false;
        soundOn = data['soundOn'] == true;
        reducedMotion = data['reducedMotion'] == true;
        name = data['name'] as String? ?? name;
        email = data['email'] as String? ?? email;
        experience = data['experience'] as String? ?? experience;
        preference = data['preference'] as String? ?? preference;
        goal = data['goal'] as String? ?? goal;
        equipment = data['equipment'] as String? ?? equipment;
        history.addAll(
          (data['history'] as List? ?? []).map(
            (e) => Map<String, dynamic>.from(e as Map),
          ),
        );
        plans.addAll(
          (data['plans'] as List? ?? []).map(
            (e) => Map<String, dynamic>.from(e as Map),
          ),
        );
        bookmarks.addAll((data['bookmarks'] as List? ?? []).cast<String>());
        completedChallenges.addAll(
          (data['completedChallenges'] as List? ?? []).cast<String>(),
        );
        unlocked.addAll((data['unlocked'] as List? ?? []).cast<String>());
        notices.addAll(
          (data['notices'] as List? ?? []).map(
            (e) => Map<String, dynamic>.from(e as Map),
          ),
        );
      } catch (_) {
        // Corrupt demo data can be reset from Settings.
        seedNotices = true;
      }
    }
    if (seedNotices && notices.isEmpty) {
      notices.addAll([
        {
          'id': 'n1',
          'title': 'Selamat datang di STRIVO',
          'body': 'Mulai dengan aktivitas yang nyaman.',
          'read': false,
        },
        {
          'id': 'n2',
          'title': 'Istirahat juga penting',
          'body': 'Ambil jeda saat membutuhkannya.',
          'read': false,
        },
        {
          'id': 'n3',
          'title': 'Pencapaian STRIVO Starter',
          'body': 'Selesaikan personal setup untuk membuka badge pertama.',
          'read': false,
        },
        {
          'id': 'n4',
          'title': 'Rencanakan aktivitas',
          'body': 'Jadwalkan hari aktif atau hari istirahat.',
          'read': false,
        },
        {
          'id': 'n5',
          'title': 'Belajar bersama',
          'body': 'Baca tips kebiasaan sehat.',
          'read': false,
        },
      ]);
    }
    notifyListeners();
  }

  Future<void> save() async {
    notifyListeners();
    if (soundOn) {
      try {
        await SystemSound.play(SystemSoundType.click);
      } catch (_) {}
    }
    final value = jsonEncode({
      'seenOnboarding': seenOnboarding,
      'loggedIn': loggedIn,
      'rememberLogin': rememberLogin,
      'setupDone': setupDone,
      'demoMode': demoMode,
      'notificationsOn': notificationsOn,
      'soundOn': soundOn,
      'reducedMotion': reducedMotion,
      'name': name,
      'email': email,
      'experience': experience,
      'preference': preference,
      'goal': goal,
      'equipment': equipment,
      'history': history,
      'plans': plans,
      'bookmarks': bookmarks.toList(),
      'completedChallenges': completedChallenges.toList(),
      'unlocked': unlocked.toList(),
      'notices': notices,
    });
    try {
      await _channel.invokeMethod<void>('write', {'key': _key, 'value': value});
      storageError = null;
    } on MissingPluginException {
      /* In-memory preview on unsupported platforms. */
    } on PlatformException {
      storageError = 'Perubahan belum dapat disimpan di perangkat ini.';
      notifyListeners();
    }
  }

  Future<void> finishOnboarding() async {
    seenOnboarding = true;
    await save();
  }

  Future<void> login(String address, {bool remember = true}) async {
    email = address;
    loggedIn = true;
    rememberLogin = remember;
    await save();
  }

  Future<void> register(String displayName, String address) async {
    name = displayName;
    email = address;
    loggedIn = true;
    setupDone = false;
    demoMode = false;
    history.clear();
    plans.clear();
    unlocked.clear();
    completedChallenges.clear();
    bookmarks.clear();
    await save();
  }

  Future<void> finishSetup() async {
    setupDone = true;
    unlocked.add('starter');
    await save();
  }

  Future<void> logout() async {
    loggedIn = false;
    await save();
  }

  Future<void> toggleBookmark(String id) async {
    if (!bookmarks.remove(id)) bookmarks.add(id);
    await save();
  }

  Future<void> record(
    String id,
    String title,
    int seconds,
    int completed,
    bool finished,
  ) async {
    if (history.any((e) => e['id'] == id)) return;
    history.insert(0, {
      'id': id,
      'title': title,
      'date': DateTime.now().toIso8601String(),
      'seconds': seconds,
      'completed': completed,
      'finished': finished,
    });
    if (history.length == 1) unlocked.add('first');
    await save();
  }

  Future<void> addPlan(
    DateTime date,
    String title,
    bool rest, [
    String? id,
  ]) async {
    if (id != null) plans.removeWhere((e) => e['id'] == id);
    plans.add({
      'id': id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      'date': DateTime(date.year, date.month, date.day).toIso8601String(),
      'title': title,
      'rest': rest,
    });
    unlocked.add('planner');
    if (rest && history.isNotEmpty) unlocked.add('balance');
    await save();
  }

  Future<void> deletePlan(String id) async {
    plans.removeWhere((e) => e['id'] == id);
    await save();
  }

  Future<void> completeChallenge(String id) async {
    completedChallenges.add(id);
    await save();
  }

  Future<void> markExplored() async {
    unlocked.add('explorer');
    await save();
  }

  Future<void> markRead() async {
    unlocked.add('knowledge');
    await save();
  }

  Future<void> resetDemo() async {
    history.clear();
    plans.clear();
    bookmarks.clear();
    completedChallenges.clear();
    unlocked.clear();
    demoMode = false;
    await save();
  }

  Future<void> enableDemo() async {
    if (demoMode) return;
    demoMode = true;
    for (var i = 1; i <= 14; i++) {
      final date = DateTime.now().subtract(Duration(days: i));
      if (i % 3 == 0) {
        plans.add({
          'id': 'demo_rest$i',
          'date': DateTime(date.year, date.month, date.day).toIso8601String(),
          'title': 'Hari istirahat demo',
          'rest': true,
        });
      } else {
        history.add({
          'id': 'demo$i',
          'title': 'Aktivitas demo',
          'date': date.toIso8601String(),
          'seconds': 360 + i * 20,
          'completed': 3,
          'finished': true,
        });
      }
    }
    await save();
  }

  int get activeDays =>
      history.map((e) => (e['date'] as String).substring(0, 10)).toSet().length;
  int get restDays => plans.where((e) => e['rest'] == true).length;
}
