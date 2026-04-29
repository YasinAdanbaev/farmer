import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../data/model/weather_day_model.dart';

class DayTile extends StatelessWidget {
  final WeatherDayModel day;

  const DayTile({super.key, required this.day});

  @override
  Widget build(BuildContext context) {
    final dateText = DateFormat('dd.MM', 'ky').format(day.date);
    final iconUrl = 'http://openweathermap.org/img/wn/${day.iconCode}@2x.png';

    return Container(
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.all(6),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(dateText, style: const TextStyle(fontWeight: FontWeight.bold)),
          Image.network(iconUrl, width: 40, height: 40),
          Text('+${day.minTemp.round()}°'),
          Text('+${day.maxTemp.round()}°'),
        ],
      ),
    );
  }
}
