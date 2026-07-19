import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'services/hive_service.dart';
import 'utils/app_constants.dart';

Future<void> main() async {
  // Required because we call an async Hive init before runApp.
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive, register the Note adapter, and open the notes box.
  await HiveService.instance.init();

  runApp(const SimpleNotesApp());
}

class SimpleNotesApp extends StatelessWidget {
  const SimpleNotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
