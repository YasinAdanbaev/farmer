part of 'locale_bloc.dart';

@freezed
class LocaleEvent with _$LocaleEvent implements GenericEvent {
  const factory LocaleEvent.select(AppLocalizationEnum locale) = _Selected;

  const factory LocaleEvent.init() = _Init;
}
