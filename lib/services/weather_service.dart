import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/weather.dart';

/// An error with a message that is safe to show to the user.
class WeatherException implements Exception {
  final String message;
  WeatherException(this.message);
}

/// Gets the current campus weather from Open-Meteo.
class WeatherService {
  // Campus location (Cairo). Change these to your campus.
  static const _latitude = 30.0444;
  static const _longitude = 31.2357;

  Future<Weather> fetchWeather() async {
    final url = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': '$_latitude',
      'longitude': '$_longitude',
      'current':
          'temperature_2m,relative_humidity_2m,wind_speed_10m,weather_code',
    });

    try {
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw WeatherException(
          'The weather service failed (code ${response.statusCode}).',
        );
      }

      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return Weather.fromJson(json);
    } on TimeoutException {
      throw WeatherException('The request took too long. Please try again.');
    } on http.ClientException {
      throw WeatherException('No internet connection. Check your network.');
    } on FormatException {
      throw WeatherException('The weather data could not be read.');
    }
  }
}