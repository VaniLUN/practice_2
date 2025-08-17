import 'package:flutter/material.dart';

final theme = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
  fontFamily: 'Ledger',
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: Colors.white, fontSize: 18, height: 0.9),
    bodyMedium: TextStyle(color: Colors.white, fontSize: 16),
    labelLarge: TextStyle(color: Colors.white, fontSize: 12),
    labelMedium: TextStyle(color: Colors.white, fontSize: 10),
    bodySmall: TextStyle(color: Colors.black, fontSize: 12),
    titleLarge: TextStyle(color: Colors.white, fontSize: 21),
    titleMedium: TextStyle(color: Colors.white, fontSize: 16),
  ),
  useMaterial3: true,
);
