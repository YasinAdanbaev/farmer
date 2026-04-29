part of 'weather_bloc.dart';

@freezed
sealed class WeatherEvent with _$WeatherEvent implements GenericEvent {
  const factory WeatherEvent.get() = _Get;
}
