// lib/utils/theme_data.dart

import 'package:flutter/material.dart';

// Colores según la propuesta de diseño:
const Color primaryBlack = Color(0xFF000000);
const Color accentBlue = Color(0xFF1E90FF);
const Color accentNeonGreen = Color(0xFF39FF14);
const Color textWhite = Color(0xFFFFFFFF);
// Corregido el hex de Gris Claro de 6 a 8 dígitos (0xD3D3D3 -> 0xFFD3D3D3)
const Color textLightGray = Color(0xFFD3D3D3); 

// Fuentes
const String fontPrimary = 'Roboto';
const String fontHeader = 'Orbitron';

ThemeData gamerTheme() {
  return ThemeData(
    // 1. Esquema de color general
    brightness: Brightness.dark,
    primaryColor: accentBlue,
    scaffoldBackgroundColor: primaryBlack,
    canvasColor: primaryBlack,
    
    // 2. Definición de la tipografía
    fontFamily: fontPrimary,

    // 3. Estilos de texto
    textTheme: const TextTheme(
      // Se usan los estilos genéricos para que el theme funcione sin definir todos
      displayLarge: TextStyle(fontFamily: fontHeader, color: textWhite),
      displayMedium: TextStyle(fontFamily: fontHeader, color: textWhite),
      displaySmall: TextStyle(fontFamily: fontHeader, color: textWhite),
      headlineLarge: TextStyle(fontFamily: fontHeader, color: textWhite),
      headlineMedium: TextStyle(fontFamily: fontHeader, color: textWhite),
      headlineSmall: TextStyle(fontFamily: fontHeader, color: textWhite),
      titleLarge: TextStyle(color: textWhite),
      titleMedium: TextStyle(color: textLightGray),
      bodyLarge: TextStyle(color: textWhite),
      bodyMedium: TextStyle(color: textLightGray),
    ),

    // 4. Configuración de widgets comunes
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryBlack,
      foregroundColor: textWhite,
      elevation: 0,
      titleTextStyle: TextStyle(
        fontFamily: fontHeader,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: textWhite,
      ),
    ),

    // 5. Estilos de elementos interactivos
    colorScheme: ColorScheme.dark(
      primary: accentBlue,
      secondary: accentNeonGreen, 
      surface: primaryBlack,
      // 'background' está obsoleto, usamos 'surface' como reemplazo para el tema oscuro
      // y 'background' se define en el copyWith para compatibilidad.
      onPrimary: textWhite,
      onSecondary: primaryBlack,
    ).copyWith(background: primaryBlack),
  );
}