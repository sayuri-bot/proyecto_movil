import 'package:flutter/material.dart';
import 'screen_carga.dart';
import 'tema.dart';
import 'login.dart';
import 'principal.dart';
void main() {
  runApp(const Cafeapp());
}

class Cafeapp extends StatefulWidget {
  const Cafeapp({super.key});

  @override
  State<Cafeapp> createState() => _CafeappState();
}

class _CafeappState extends State<Cafeapp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Café App',
      theme: temaEjecutivo,
      initialRoute: '/splash',
      routes: {
        '/': (context) => const SplashScreen(),
        '/principal': (context) => const PrincipalScreen(),
        '/login': (context) => const LoginScreen(),
        '/producto': (context) => const LoginScreen(),
      },
    );
  }
}