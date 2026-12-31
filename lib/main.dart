import 'package:flutter/material.dart';
import 'app.dart';
import 'core/firebase.dart';
import 'core/settings.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = await Settings.load();
  final firebase = await initFirebase();
  runApp(LaitProApp(settings: settings, firebase: firebase));
}
