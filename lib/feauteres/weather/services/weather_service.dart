// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import '../data/model/weather_day_model.dart';
// import '../models/weather_day.dart';

// class WeatherService {
//   static const _apiKey = 'YOUR_API_KEY_HERE';
//   static const _lat = '42.8746'; // Bishkek
//   static const _lon = '74.6122';

//   Future<List<WeatherDayModel>> fetch7DayForecast() async {
//     final url =
//         'https://api.openweathermap.org/data/2.5/onecall?lat=$_lat&lon=$_lon&exclude=current,minutely,hourly,alerts&units=metric&lang=ky&appid=$_apiKey';

//     final response = await http.get(Uri.parse(url));
//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       final List days = data['daily'];
//       return days.take(7).map((day) => WeatherDay.fromJson(day)).toList();
//     } else {
//       throw Exception('API Error');
//     }
//   }
// }
