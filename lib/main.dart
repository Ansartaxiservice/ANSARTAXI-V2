import 'screens/home_screen.dart';
import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';
import 'screens/welcome_screen.dart';

void main() {
  runApp(const AnsarTaxiApp());
}

class AnsarTaxiApp extends StatelessWidget {
  const AnsarTaxiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AnsarTaxi',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.amber,
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/welcome': (context) => const WelcomeScreen(),
'/home': (context) =>  HomeScreen(),
      },
    );
  }
}
