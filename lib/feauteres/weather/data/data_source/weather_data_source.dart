import 'dart:convert';

import 'package:farmer/core/bases/auto_bloc/auto_bloc.dart';
import 'package:farmer/core/bases/network/data_sources/authorized_data_source.dart';
import 'package:http/http.dart' as http;

import '../model/weather_day_model.dart';
import '../repository/weather_repository.dart';

const _apiKey = 'cdb57ca3e28a41afde81beeb9dee84ad';
const _lat = '42.8746'; // Bishkek
const _lon = '74.6122';

class WeatherDataSource extends AuthorizedDataSource
    implements WeatherRepository {
  @override
  Future<List<WeatherDayModel>> getForeCast() async {
    final url =
        'https://api.openweathermap.org/data/3.0/onecall/timemachine?lat=$_lat&lon=$_lon&exclude=current,minutely,hourly,alerts&units=metric&lang=ky&appid=$_apiKey';

    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List days = data['daily'];
      return days.take(7).map((day) => WeatherDayModel.fromJson(day)).toList();
    } else {
      // throw ResponseError(data: 'Api Errr');
      throw ResponseError(
        message: 'Ошибка на сервере погоды',
        statusCode: response.statusCode,
        data: response.body,
      );
    }
  }
}
