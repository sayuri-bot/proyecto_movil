import 'package:flutter/material.dart';

class ColoresApp {
  static const fondo = Color(0xFFF5F7FA);
  static const cards = Color(0xFFFFFFFF);
  //BOTON PRIMARIO
  static const boton = Color(0xFF2563EB);
  //EN STOCK
  static const exito = Color(0xFF16A34A);
  //stock bajo
  static const advertencia = Color(0xFFF59E0B);
  //sin stock
  static const peligro = Color(0xFF7F1D1D);
  // TEXTO 
  static const textoPrincipal = Color(0xFF1E293B);
  static const textoSecundario = Color(0xFF64748B);
}

final ThemeData temaEjecutivo = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  scaffoldBackgroundColor: ColoresApp.fondo,
  fontFamily: 'Albert Sans',

  colorScheme: const ColorScheme.light(
    primary: ColoresApp.boton,
    secondary: ColoresApp.boton,
    surface: ColoresApp.cards,
    error: ColoresApp.peligro,
  ),

  appBarTheme: const AppBarTheme(
    backgroundColor: ColoresApp.cards,
    elevation: 0,
    centerTitle: true,
    foregroundColor: ColoresApp.textoPrincipal,
  ),

  cardTheme: CardThemeData(
    color: ColoresApp.cards,
    elevation: 2,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: ColoresApp.boton,
      foregroundColor: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(vertical: 16),
    ),
  ),

  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(
        color: ColoresApp.boton,
        width: 1.5,
      ),
    ),
    labelStyle: const TextStyle(
      color: ColoresApp.textoSecundario,
    ),
  ),

  textTheme: const TextTheme(
    titleLarge: TextStyle(
      fontWeight: FontWeight.w600,
      color: ColoresApp.textoPrincipal,
    ),
    bodyMedium: TextStyle(
      color: ColoresApp.textoPrincipal,
    ),
    bodySmall: TextStyle(
      color: ColoresApp.textoSecundario,
    ),
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
  backgroundColor: ColoresApp.cards,
  selectedItemColor: ColoresApp.boton,
  unselectedItemColor: ColoresApp.textoSecundario,
  showUnselectedLabels: true,
  type: BottomNavigationBarType.fixed,
),

);
