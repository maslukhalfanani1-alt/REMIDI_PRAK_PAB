import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; 
import 'splash_screen.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const SpaceNewsApp());
}

class SpaceNewsApp extends StatelessWidget {
  const SpaceNewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF2196F3), 
        scaffoldBackgroundColor: Colors.white, 
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: const Color(0xFF2196F3),
          secondary: const Color(0xFFEF5350), 
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2196F3),
          foregroundColor: Colors.white,
        ),
      ), 
      home: const SplashScreen(),
    );
  }
}