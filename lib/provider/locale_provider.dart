import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wesal_app/core/assets_text_manager/assets_text_manager.dart';


class LocaleProvider with ChangeNotifier {
  Locale _locale = window.locale;

  Locale get locale => _locale;

  Future<void> setLocale(Locale locale) async {
    _locale = locale;
    TextManager.setLocale(locale);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('locale', locale.languageCode);

    notifyListeners();
  }

  Future<void> loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString('locale');
        if (code != null) {
      _locale = Locale(code);
    } else {
      _locale = window.locale; 
          }

    TextManager.setLocale(_locale);
    notifyListeners();
  }
}
