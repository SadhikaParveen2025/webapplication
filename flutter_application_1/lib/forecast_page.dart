import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ForecastPage extends StatelessWidget {
  final String cityName;
  final String userName;

  const ForecastPage({
    super.key,
    required this.cityName,
    required this.userName,
  });

  List<Map<String, String>> get forecastData {
    final today = DateTime.now();
    final sampleConditions = [
      {
        'emoji': '☁️',
        'condition': 'Mostly Cloudy',
        'temp': '28°C / 27°C',
        'rain': '67%',
      },
      {
        'emoji': '🌦️',
        'condition': 'Rain Showers',
        'temp': '28°C / 26°C',
        'rain': '58%',
      },
      {
        'emoji': '⛈️',
        'condition': 'Thunderstorms',
        'temp': '29°C / 26°C',
        'rain': '72%',
      },
      {
        'emoji': '🌤️',
        'condition': 'Partly Sunny',
        'temp': '30°C / 27°C',
        'rain': '35%',
      },
      {
        'emoji': '🌥️',
        'condition': 'Scattered Clouds',
        'temp': '31°C / 27°C',
        'rain': '20%',
      },
    ];

    return List.generate(5, (index) {
      final date = today.add(Duration(days: index));
      final fullDate = DateFormat('EEEE, MMM d').format(date);
      final label = switch (index) {
        0 => 'Today',
        1 => 'Tomorrow',
        _ => DateFormat('EEEE').format(date),
      };

      return {
        'emoji': sampleConditions[index]['emoji']!,
        'label': label,
        'condition': sampleConditions[index]['condition']!,
        'temp': sampleConditions[index]['temp']!,
        'rain': sampleConditions[index]['rain']!,
        'date': fullDate,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final forecast = forecastData;

    return Scaffold(
      backgroundColor: const Color(0xFFFFE4E1), // Light pink
      appBar: AppBar(
        title: Text(
          '5-Day Forecast for $cityName',
          style: const TextStyle(color: Colors.black87),
        ),
        backgroundColor: const Color(0xFFFFC0CB), // Soft pink
        elevation: 2,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, $userName!',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: forecast.length,
                itemBuilder: (context, index) {
                  final day = forecast[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    color: Colors.white.withOpacity(0.9),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            day['emoji']!,
                            style: const TextStyle(fontSize: 32),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${day['label']} - ${day['condition']}',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${day['temp']} • ${day['rain']} chance of rain',
                                  style: const TextStyle(fontSize: 14),
                                ),
                                Text(
                                  '📅 ${day['date']}',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
