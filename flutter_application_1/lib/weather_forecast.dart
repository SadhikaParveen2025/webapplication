import 'package:flutter/material.dart';

class ForecastPage extends StatelessWidget {
  final List<Map<String, String>> forecastData = [
    {
      'day': 'Today',
      'icon': '☁️',
      'condition': 'Mostly Cloudy',
      'temp': '28°C / 27°C',
      'rain': '67%',
    },
    {
      'day': 'Tomorrow',
      'icon': '🌦️',
      'condition': 'Rain Showers',
      'temp': '28°C / 26°C',
      'rain': '58%',
    },
    {
      'day': 'Saturday',
      'icon': '⛈️',
      'condition': 'Thunderstorms',
      'temp': '29°C / 26°C',
      'rain': '72%',
    },
    {
      'day': 'Sunday',
      'icon': '🌤️',
      'condition': 'Partly Sunny',
      'temp': '30°C / 27°C',
      'rain': '35%',
    },
    {
      'day': 'Monday',
      'icon': '🌥️',
      'condition': 'Scattered Clouds',
      'temp': '31°C / 27°C',
      'rain': '20%',
    },
  ];

  ForecastPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF4E6), // pastel peach background
      appBar: AppBar(
        title: const Text('5-Day Forecast'),
        backgroundColor: Colors.orange.shade100, // pastel orange AppBar
        foregroundColor: Colors.black87,
      ),
      body: ListView.builder(
        itemCount: forecastData.length,
        itemBuilder: (context, index) {
          final forecast = forecastData[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            color: Colors.white.withOpacity(0.8), // soft white card background
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: Text(
                forecast['icon']!,
                style: const TextStyle(fontSize: 32),
              ),
              title: Text(
                forecast['day']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('${forecast['condition']} - ${forecast['temp']}'),
              trailing: Text('Rain: ${forecast['rain']}'),
            ),
          );
        },
      ),
    );
  }
}
