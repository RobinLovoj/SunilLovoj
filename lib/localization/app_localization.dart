import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

String getTranslated(String key, BuildContext context) {
  return tr(key, context: context);
}

void changeLocale(BuildContext context, {String lncode = 'en'}) {
  try {
    context.setLocale(Locale(lncode));
  } catch (e) {
    print("Error Setting Locale $e");
  }
}

class app_localization {
  static const String localePath = 'assets/language';
  static List<Locale> supportedlocals = [
    Locale('en'),
    Locale('hi'),
    Locale('ar'),
    Locale('fr'),
    Locale('de'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('mr'),
    Locale('pt'),
    Locale('ru'),
    Locale('ta'),
    Locale('te'),
    Locale('tr'),
    Locale('es'),
    Locale('vi'),
  ];

  static Locale fallBackLocale = Locale('en');
}
