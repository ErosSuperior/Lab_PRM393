import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  final String weatherUrl = 'https://api.open-meteo.com/v1/forecast';
  final String geocodingUrl = 'https://geocoding-api.open-meteo.com/v1/search';

  Future<Weather> fetchWeather(String city) async {
    // 1. Get coordinates for the city
    final geoResponse = await http.get(Uri.parse('$geocodingUrl?name=$city&count=1&language=en&format=json'));
    
    if (geoResponse.statusCode != 200) {
      throw Exception('Failed to connect to geocoding service');
    }

    final geoData = json.decode(geoResponse.body);
    if (geoData['results'] == null || (geoData['results'] as List).isEmpty) {
      throw Exception('City not found: $city');
    }

    final location = geoData['results'][0];
    final lat = location['latitude'];
    final lon = location['longitude'];
    final cityName = location['name'];

    // 2. Fetch weather for those coordinates
    final weatherResponse = await http.get(
      Uri.parse('$weatherUrl?latitude=$lat&longitude=$lon&current_weather=true')
    );

    if (weatherResponse.statusCode == 200) {
      return Weather.fromJson(json.decode(weatherResponse.body), cityName);
    } else {
      throw Exception('Failed to load weather data');
    }
  }
}
