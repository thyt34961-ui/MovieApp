import 'package:flutter/material.dart';
import 'parent_screen.dart';
import 'dark_logic.dart';
import 'package:provider/provider.dart';

class ApiApp extends StatelessWidget {
  const ApiApp({super.key});

  @override
  Widget build(BuildContext context) {
    bool dark = context.watch<DarkLogic>().dark;

    return MaterialApp(
      home: ParentScreen(),
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      ), // ThemeData
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
          brightness: Brightness.dark,
        ), // ColorScheme.fromSeed
      ), // ThemeData
    ); // MaterialApp
  }
}