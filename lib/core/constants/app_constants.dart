import 'package:flutter/material.dart';

class AppConstants {
  static const String appName = 'Arboreal Archive';
  static const String baseUrl = 'http://localhost:8080/api';

  // API Endpoints
  static const String treesEndpoint = '/trees';
  static const String categoriesEndpoint = '/trees/categories';

  // Trefle API Configuration
  static const String trefleApiEndpoint = 'https://trefle.io/api/v1/plants';
  static const String trefleApiToken = 'usr-7rf6-7ptU6BllKWRc2p5TIiiPp2_2o7B46wVOFg-uPw';
}

class AppColors {
  static const MaterialColor primaryColor = MaterialColor(
    0xFF2E7D32,
    <int, Color>{
      50: Color(0xFFE8F5E8),
      100: Color(0xFFC8E6C9),
      200: Color(0xFFA5D6A7),
      300: Color(0xFF81C784),
      400: Color(0xFF66BB6A),
      500: Color(0xFF4CAF50),
      600: Color(0xFF43A047),
      700: Color(0xFF388E3C),
      800: Color(0xFF2E7D32),
      900: Color(0xFF1B5E20),
    },
  );

  static const MaterialColor secondaryColor = MaterialColor(
    0xFF558B2F,
    <int, Color>{
      50: Color(0xFFF1F8E9),
      100: Color(0xFFDCEDC8),
      200: Color(0xFFC5E1A5),
      300: Color(0xFFAED581),
      400: Color(0xFF9CCC65),
      500: Color(0xFF8BC34A),
      600: Color(0xFF7CB342),
      700: Color(0xFF689F38),
      800: Color(0xFF558B2F),
      900: Color(0xFF33691E),
    },
  );

  static const Color backgroundColor = Color(0xFFF5F5F5);
  static const Color cardColor = Colors.white;
  static const Color textColor = Color(0xFF333333);
}