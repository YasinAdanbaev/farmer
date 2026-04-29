import 'dart:convert';
import 'dart:ui';

import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';
import 'package:farmer/core/local_storage/storage.dart';
import 'package:farmer/core/localization/app_localizations.dart';
import 'package:farmer/core/localization/data/data_source/language_data_source.dart';

part 'locale_event.dart';
part 'locale_state.dart';
part 'locale_bloc.freezed.dart';

class LocaleBloc extends AutoBloc<LocaleEvent, LocaleState> {
  LocaleBloc({required this.langDataSource})
    : super(const LocaleState.loading()) {
    on<_Selected>((event, emit) async {
      emit(LocaleState.set(Locale(event.locale.label)));

      Storage().saveSelectedLocale(event.locale.label);
    });

    on<_Init>((event, emit) async {
      final resp = await langDataSource.fetchLanguages();

      if (resp.isNotEmpty) {
        final storage = Storage();
        List<String> supportedLanguageList = [];

        for (final element in resp) {
          storage.writeToSharedStorage(
            element.culture!,
            json.encode(Map.of(element.localizations!)),
          );

          supportedLanguageList.add(element.culture!);
        }

        storage.saveLanguageList(supportedLanguageList);

        final selectedLocale = storage.selectedLocale;
        final languageCode =
            selectedLocale ?? AppLocalizations.deviceLanguageCode;

        emit(LocaleState.set(Locale(languageCode)));
      }
    });
  }

  final LanguageDataSource langDataSource;

  @override
  LocaleState errorFactory(String message) {
    return LocaleState.error(message);
  }
}
