import 'package:flutter/material.dart';

final lightTheme = ThemeData(
  primaryColor: Colors.deepPurple,
  useMaterial3: false,
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
  iconTheme: IconThemeData(
    color: Colors.white,
  )
);

final darkTheme = ThemeData.dark(
  useMaterial3: false,
).copyWith(
  primaryColor: Colors.deepPurple,
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.deepPurple,
  ),
  iconTheme: IconThemeData(
    color: Colors.white,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ButtonStyle(
      backgroundColor: WidgetStatePropertyAll(
        Colors.deepPurple,
      )
    )
  )
);
