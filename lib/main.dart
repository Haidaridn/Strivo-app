import 'package:flutter/material.dart';
import 'app/app.dart';
import 'core/store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = StrivoStore();
  await store.load();
  runApp(StrivoApp(store: store));
}
