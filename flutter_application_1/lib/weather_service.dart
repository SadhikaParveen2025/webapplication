import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  final String apiKey = 'bbb18cee2733c1f05e6c54ef43199930';

  Future<Map<String, dynamic>> fetchWeather(String city) async {
    final cleanedCity = city.trim();

    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?q=$cleanedCity&appid=$apiKey&units=metric',
    );

    print('🔍 Fetching weather for: $cleanedCity');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      print('✅ Weather data loaded');
      return jsonDecode(response.body);
    } else {
      print('❌ Error ${response.statusCode}: ${response.reasonPhrase}');
      throw Exception('Failed to load weather data for $cleanedCity');
    }
  }
}
