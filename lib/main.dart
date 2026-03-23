import 'package:flutter/material.dart';
import 'auth_state.dart';
import 'theme_state.dart';
import 'signin.dart';
import 'list.dart';

void main() {
  runApp(const MyApp());
} // ✅ main is CLOSED

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

// 👇 This class builds your UI
class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: ThemeState.isDarkMode,
      builder: (context, isDarkMode, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,

          // 🌞 Light Theme
          theme: ThemeData(
            brightness: Brightness.light,
            primarySwatch: Colors.indigo,
            scaffoldBackgroundColor: const Color(0xFFF5F7FB),
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
            ),
          ),

          // 🌙 Dark Theme
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            primarySwatch: Colors.indigo,
            scaffoldBackgroundColor: Colors.black,
            appBarTheme: AppBarTheme(
              backgroundColor: Colors.grey[900],
              foregroundColor: Colors.white,
            ),
          ),

          // 🔄 Theme switch
          themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,

          // 🔒 THIS MUST EXIST
          home: AuthState.isLoggedIn ? const TodoPage() : const Signin(),
        );
      },
    );
  }
}
