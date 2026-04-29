import 'dart:io';

import 'package:farmer/core/local_storage/storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert' show json;
import 'app_localizations_delegate.dart';

class AppLocalizations {
  AppLocalizations({required this.locale});

  final Locale locale;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const delegate = AppLocalizationsDelegate();

  final Map<String, String> _localizedStrings = {};

  Future<void> load() async {
    final contents = Storage().get<String>(locale.languageCode, '');

    Map<String, dynamic> jsonMap;

    if (contents.isNotEmpty) {
      jsonMap = json.decode(contents);
    } else {
      String jsonString = await rootBundle.loadString(
        'assets/i18n/app_${locale.languageCode}.json',
      );
      jsonMap = json.decode(jsonString);
    }

    jsonMap.forEach((key, value) {
      if (value != null && value is String) {
        _localizedStrings[key] = value;
      } else {
        _localizedStrings[key] = key;
      }
    });
  }

  String translate(String key) {
    final String translatedString = _localizedStrings[key] ?? key;
    return translatedString;
  }

  bool get isKyLocale => locale.languageCode == 'ky';

  String get currentLocale => locale.languageCode.toUpperCase();
  String get curLocale => locale.languageCode;
  String? get countryCode => locale.countryCode;

  String get currentLocaleFull {
    final AppLocalizationEnum appLocalization = AppLocalizationEnum.values
        .firstWhere((e) => e.label == locale.languageCode);
    return appLocalization.labelFull;
  }

  static String get deviceLanguageCode {
    String languageCode;

    try {
      languageCode = Platform.localeName.split('_')[0];
    } catch (_) {
      languageCode = Platform.localeName;
    }

    if (!["ky", "ru"].contains(languageCode)) {
      languageCode = "ru";
    }

    return languageCode;
  }
}

enum AppLocalizationEnum {
  ru('ru', 'Русский'),
  en('ky', 'Кыргызча');

  const AppLocalizationEnum(this.label, this.labelFull);

  final String label;
  final String labelFull;

  static AppLocalizationEnum fromString(String? value) {
    return AppLocalizationEnum.values.firstWhere(
      (element) => element.label == value,
      orElse: () => AppLocalizationEnum.en,
    );
  }
}
