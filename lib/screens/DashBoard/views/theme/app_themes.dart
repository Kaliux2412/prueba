import 'package:flutter/material.dart';

class AppThemes {
  static final lightTheme = ThemeData(
    
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: AppBarTheme(color: const Color.fromARGB(255, 172, 200, 222)),
    colorScheme: ColorScheme.light(
      surface: Colors.grey.shade100,
      onSurface: Colors.black,
      primary: Colors.blue,
      onPrimary: Colors.white,
      onSecondary: Colors.blueGrey,
    )
  );

  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    // primarySwatch: const Color.fromARGB(255, 255, 255, 255),
    scaffoldBackgroundColor: Colors.grey[900],
    appBarTheme: AppBarTheme(
      backgroundColor: const Color.fromARGB(255, 53, 54, 55),
      foregroundColor: Colors.white,
      iconTheme: IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(color: Colors.white),

    ),
    
    
  );

}