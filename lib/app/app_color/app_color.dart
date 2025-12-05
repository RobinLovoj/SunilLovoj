import 'package:flutter/material.dart';

class AppColor {
  static AppColor? _instance;
  // Avoid self instance
  AppColor._();
  //////
  static const Color _whitText = Color(0xFFFFFFFF);
  static Color get whiteText => _whitText;

  //////
  static const Color _appBarWhiteColor = Color(0xFFFFFFFF);
  static Color get appBarWhiteColor => _appBarWhiteColor;
  /////////
  static const Color _buttonBlackBackground = Color(0xFF000000);
  static Color get buttonBlackBackground => _buttonBlackBackground;

  /////////
  static const Color _greyBackground = Colors.grey;
  static Color get greyBackground => _greyBackground;

  /////////
  static const Color _greyText = Color(0xff5A5A5A);
  static Color get greyText => _greyText;

  /////////
  static const Color _pinkAuthBackground = Color.fromARGB(255, 203, 66, 182);
  static Color get pinkAuthBackground => _pinkAuthBackground;

  static const Color _pinkButton = Color(0xFFF603D0);
  static Color get pinkButton => _pinkButton;

  static const Color _pinkText = Color(0xFFF603D0);
  static Color get pinkText => _pinkText;

  static Color _pinkButtonShadowColor = Color(0xFFF603D0).withValues(alpha: 0.3);
  static Color get pinkButtonShadowColor => _pinkButtonShadowColor;
  static Color primaryColor = const Color(0xFF1C3E66);
  static Color secondaryColor = const Color.fromARGB(255, 3, 8, 104);
  static Color white = const Color(0xFFFFFFFF);
  static Color black = const Color(0xFF000000);
  static Color blackGrey = const Color.fromARGB(255, 39, 39, 39);
  static Color backgroundBlack = const Color.fromARGB(255, 37, 37, 37);
  static Color backgroundWhite = const Color.fromARGB(255, 255, 255, 255);
  static Color backgroundGray = const Color.fromARGB(255, 240, 240, 240);

  static MaterialColor primarySwatch = const MaterialColor(
    0xFF1C3E66,
    {
      50: Color(0xFF8e9fb3),
      100: Color(0xFF778ba3),
      200: Color(0xFF607894),
      300: Color(0xFF496585),
      400: Color(0xFF335175),
      500: Color(0xFF1C3E66),
      600: Color(0xFF19385c),
      700: Color(0xFF163252),
      800: Color(0xFF142b47),
      900: Color(0xFF11253d),
    },
  );

  static const Color _appBarColor = Color(0xFFFFFFFF);
  static Color get appBarColor => _appBarColor;
  AppColor get instance {
    _instance ??= AppColor._();

    return _instance!;
  }
}
