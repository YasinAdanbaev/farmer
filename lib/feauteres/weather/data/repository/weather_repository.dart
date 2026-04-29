import '../data_source/weather_data_source.dart';
import '../model/weather_day_model.dart';

abstract class WeatherRepository {
  factory WeatherRepository() => _WeatherRepositoryImpl();

  Future<List<WeatherDayModel>> getForeCast();
}

class _WeatherRepositoryImpl implements WeatherRepository {
  final _dataSource = WeatherDataSource();

  @override
  Future<List<WeatherDayModel>> getForeCast() {
    return _dataSource.getForeCast();
  }
}
