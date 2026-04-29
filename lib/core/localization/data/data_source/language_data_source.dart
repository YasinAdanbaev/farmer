import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:farmer/core/bases/network/data_sources/base_data_source.dart';
import 'package:farmer/core/localization/data/model/language_model.dart';

class LanguageDataSource extends BaseDataSource {
  Future<List<LanguageModel>> fetchLanguages() async {
    final String ruL = await rootBundle.loadString('assets/i18n/app_ru.json');
    final Map<String, dynamic> ruLang = jsonDecode(ruL);

    final ruModel = LanguageModel(culture: 'ru', localizations: ruLang);

    final String kyL = await rootBundle.loadString('assets/i18n/app_ky.json');
    final Map<String, dynamic> enLang = jsonDecode(kyL);
    final kyModel = LanguageModel(culture: 'ky', localizations: enLang);

    return [ruModel, kyModel];
  }
}
