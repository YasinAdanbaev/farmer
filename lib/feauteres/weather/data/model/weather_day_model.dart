class WeatherDayModel {
  final DateTime date;
  final double minTemp;
  final double maxTemp;
  final String iconCode;

  WeatherDayModel({
    required this.date,
    required this.minTemp,
    required this.maxTemp,
    required this.iconCode,
  });

  factory WeatherDayModel.fromJson(Map<String, dynamic> json) {
    return WeatherDayModel(
      date: DateTime.fromMillisecondsSinceEpoch(json['dt'] * 1000),
      minTemp: json['temp']['min'].toDouble(),
      maxTemp: json['temp']['max'].toDouble(),
      iconCode: json['weather'][0]['icon'],
    );
  }
}
