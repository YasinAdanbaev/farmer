part of 'locale_bloc.dart';

@freezed
class LocaleState with _$LocaleState {
  const factory LocaleState.loading() = LocaleLoading;

  const factory LocaleState.set(Locale locale) = LocaleSet;

  const factory LocaleState.error(String message) = LocaleError;
}
