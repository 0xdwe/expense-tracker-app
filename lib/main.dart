import 'package:flutter/material.dart';
import 'theme.dart';
import 'package:test_dart/widgets/expenses.dart';

var kColorScheme = ColorScheme.fromSeed(
  seedColor: const Color.fromARGB(255, 96, 59, 181),
);

var kDarkColorScheme = ColorScheme.fromSeed(
  brightness: Brightness.dark,
  seedColor: const Color.fromARGB(255, 5, 99, 125),
);

void main() {
  // GoogleFonts.config.allowRuntimeFetching = false;
  runApp(
    MaterialApp(
      darkTheme: ThemeData.light().copyWith(
        colorScheme: MaterialTheme.lightScheme(),
        cardTheme: const CardThemeData().copyWith(
          color: MaterialTheme.lightScheme().secondaryContainer,
          margin: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: MaterialTheme.lightScheme().onPrimaryContainer,
            foregroundColor: MaterialTheme.lightScheme().primaryContainer,
          ),
        ),
      ),
      theme: ThemeData().copyWith(
        colorScheme: MaterialTheme.lightScheme(),
        appBarTheme: const AppBarTheme().copyWith(
          backgroundColor: MaterialTheme.lightScheme().onPrimaryContainer,
          foregroundColor: MaterialTheme.lightScheme().primaryContainer,
        ),
        cardTheme: const CardThemeData().copyWith(
          color: MaterialTheme.lightScheme().secondaryContainer,
          margin: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: MaterialTheme.lightScheme().primaryContainer,
          ),
        ),
        textTheme: ThemeData().textTheme.copyWith(
              titleLarge: TextStyle(
                fontWeight: FontWeight.bold,
                color: MaterialTheme.darkScheme().secondaryContainer,
                fontSize: 16,
              ),
            ),
      ),
      themeMode: ThemeMode.system, // default
      home: const Expenses(),
    ),
  );
}
