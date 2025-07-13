import 'package:flutter/material.dart';
import '../weather_service.dart'; // adjust path if needed

class WeatherPage extends StatefulWidget {
  @override
  _WeatherPageState createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final TextEditingController cityController = TextEditingController();
  String temperature = '';
  String condition = '';
  String description = '';
  String errorMessage = '';
  String cityName = '';

  void getWeather() async {
    final city = cityController.text.trim();
    if (city.isEmpty) return;

    try {
      final weather = await WeatherService().fetchWeather(city);
      setState(() {
        temperature = weather['temperature'].toString();
        condition = weather['condition'];
        description = weather['description'];
        cityName = city;
        errorMessage = '';
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Could not fetch weather for "$city".';
        temperature = '';
        condition = '';
        description = '';
        cityName = '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('🌤️ Weather App')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Search bar
            TextField(
              controller: cityController,
              decoration: InputDecoration(
                labelText: 'Enter City Name',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),

            // Button
            ElevatedButton(onPressed: getWeather, child: Text('Get Weather')),
            SizedBox(height: 20),

            // Error message
            if (errorMessage.isNotEmpty)
              Text(errorMessage, style: TextStyle(color: Colors.red)),

            // Weather card
            if (temperature.isNotEmpty)
              Card(
                color: Colors.pink[50],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '📍 Current Weather in ${cityName[0].toUpperCase()}${cityName.substring(1)}',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        '🌡 Temperature: $temperature°C',
                        style: TextStyle(fontSize: 18),
                      ),
                      Text(
                        '🌤 Condition: $condition',
                        style: TextStyle(fontSize: 18),
                      ),
                      Text(
                        '📝 Description: $description',
                        style: TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
