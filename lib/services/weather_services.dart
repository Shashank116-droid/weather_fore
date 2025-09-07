import 'package:http/http.dart' as http;
import 'package:weather_fore/models/weathermodel.dart';
import 'dart:convert';

class WeatherServices {
  final String apiKey = '44027f94f0419a2e91cdce1d64f0d619';

  Future<Weather> featchWeather(String cityName) async {
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?q=${Uri.encodeComponent(cityName)}&appid=$apiKey&units=metric',
    );

    final response = await http.get(url);
    print('Request URL: $url');
    print('Status code: ${response.statusCode}');
    print('Response body: ${response.body}');

    if (response.statusCode == 200) {
      return Weather.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load weather data');
    }
  }
}
