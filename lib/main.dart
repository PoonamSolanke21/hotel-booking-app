import 'package:flutter/material.dart';
import 'package:live_green/home/home_screen.dart';
import 'package:live_green/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:live_green/data/theme_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp();
    print("Firebase Initialized Successfully");
  } catch (e) {
    print("Firebase Initialization Error: $e");
  }

  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      title: 'Live Green',
      debugShowCheckedModeBanner: false,

      themeMode: themeProvider.getThemeValue()
          ? ThemeMode.dark
          : ThemeMode.light,

      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.green,
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF0F0F1E),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0F0F1E),
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          iconTheme: IconThemeData(color: Colors.white),
        ),

        cardColor: const Color(0xFF1E1E2C),

        bottomSheetTheme: const BottomSheetThemeData(
          backgroundColor: Color(0xFF0F0F1E),
        ),
      ),

      home:  SplashScreen(),
    );
  }
}