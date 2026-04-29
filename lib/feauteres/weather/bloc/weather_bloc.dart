import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';

import '../data/model/weather_day_model.dart';
import '../data/repository/weather_repository.dart';

part 'weather_event.dart';
part 'weather_state.dart';
part 'weather_bloc.freezed.dart';

class WeatherBloc extends AutoBloc<WeatherEvent, WeatherState> {
  WeatherBloc() : super(const WeatherState.initial()) {
    on<_Get>((event, emit) async {
      emit(const WeatherState.loading());

      final resp = await _repo.getForeCast();

      emit(WeatherState.fetched(forecast: resp));
    });

    on<ResetEvent>((event, emit) => emit(const WeatherState.initial()));
  }

  final _repo = WeatherRepository();

  @override
  WeatherState errorFactory(String message) {
    return WeatherState.error(message);
  }
}
