import 'package:flutter/material.dart';

import 'pages/character_list_page.dart';

class MultiversoExplorerApp extends StatelessWidget {
  const MultiversoExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    const background = Color(0xFF10151D);
    const surface = Color(0xFF1B2531);
    const accent = Color(0xFF8BCF21);

    return MaterialApp(
      title: 'Multiverso Explorer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: background,
        colorScheme: const ColorScheme.dark(
          primary: accent,
          secondary: Color(0xFFB7E36A),
          surface: surface,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: background,
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      home: const CharacterListPage(),
    );
  }
}
