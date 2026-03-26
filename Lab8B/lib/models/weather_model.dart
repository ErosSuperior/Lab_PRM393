class Weather {
  final double temperature;
  final double windSpeed;
  final int weatherCode;
  final String cityName;

  Weather({
    required this.temperature,
    required this.windSpeed,
    required this.weatherCode,
    required this.cityName,
  });

  factory Weather.fromJson(Map<String, dynamic> json, String cityName) {
    final current = json['current_weather'];
    return Weather(
      temperature: (current['temperature'] as num).toDouble(),
      windSpeed: (current['windspeed'] as num).toDouble(),
      weatherCode: current['weathercode'] as int,
      cityName: cityName,
    );
  }

  String get description {
    switch (weatherCode) {
      case 0: return 'Clear sky';
      case 1:
      case 2:
      case 3: return 'Partly cloudy';
      case 45:
      case 48: return 'Foggy';
      case 51:
      case 53:
      case 55: return 'Drizzle';
      case 61:
      case 63:
      case 65: return 'Rainy';
      case 71:
      case 73:
      case 75: return 'Snowy';
      case 80:
      case 81:
      case 82: return 'Rain showers';
      case 95:
      case 96:
      case 99: return 'Thunderstorm';
      default: return 'Unknown';
    }
  }

  String get recommendation {
    if (weatherCode >= 51 && weatherCode <= 67) {
      return 'Take an umbrella, it is raining!';
    } else if (weatherCode >= 80 && weatherCode <= 82) {
      return 'Bring a raincoat, showers expected.';
    } else if (temperature > 30) {
      return 'It is very hot. Stay hydrated and avoid long outdoor activities.';
    } else if (temperature < 10) {
      return 'It is quite cold. Wear a warm jacket.';
    } else if (weatherCode <= 3 && temperature >= 18 && temperature <= 28) {
      return 'Perfect weather for a walk or outdoor sports!';
    } else {
      return 'Have a great day!';
    }
  }
}
