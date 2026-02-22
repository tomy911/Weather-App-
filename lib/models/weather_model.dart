class WeatherModel {
  final String city;
  final double maxTemp;
  final double minTemp;
  final double avrTemp;
  final DateTime date;
  final String? image;
  final String weathercondition;

  const WeatherModel({
    required this.city,
    required this.maxTemp,
    required this.minTemp,
    required this.avrTemp,
    required this.date,
    this.image,
    required this.weathercondition,
  });

  factory WeatherModel.fromJson(json) {
    return WeatherModel(
      city: json['location']['name'],
      maxTemp: json['forecast']['forecastday'][0]['day']['maxtemp_c'],
      minTemp: json['forecast']['forecastday'][0]['day']['mintemp_c'],
      avrTemp: json['forecast']['forecastday'][0]['day']['avgtemp_c'],
      date: DateTime.parse(json['current']['last_updated']),
      image: json['forecast']['forecastday'][0]['day']['condition']['icon'],
      weathercondition:
          json['forecast']['forecastday'][0]['day']['condition']['text'],
    );
  }
}
