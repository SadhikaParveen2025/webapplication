import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'forecast_page.dart';
import 'weather_service.dart';

class WeatherHomePage extends StatefulWidget {
  final String userName;
  final String cityName;

  const WeatherHomePage({
    super.key,
    required this.userName,
    required this.cityName,
  });

  @override
  State<WeatherHomePage> createState() => _WeatherHomePageState();
}

class _WeatherHomePageState extends State<WeatherHomePage> {
  final WeatherService _weatherService = WeatherService();
  Map<String, dynamic>? _weatherData;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadWeather();
  }

  Future<void> _loadWeather() async {
    try {
      final data = await _weatherService.fetchWeather(widget.cityName);
      setState(() {
        _weatherData = data;
        _isLoading = false;
        _error = null;
      });
    } catch (e) {
      setState(() {
        _error = 'Could not fetch weather data.';
        _isLoading = false;
      });
    }
  }

  String getFormattedDate() {
    final now = DateTime.now();
    return DateFormat('EEEE, MMMM d').format(now);
  }

  @override
  Widget build(BuildContext context) {
    final weather = _weatherData;
    final main = weather?['main'];
    final wind = weather?['wind'];
    final condition = weather?['weather']?[0]?['description'];

    return Scaffold(
      backgroundColor: const Color(0xFFCCE5FF),
      appBar: AppBar(
        title: Text(
          'Weather for ${widget.cityName}',
          style: const TextStyle(color: Colors.black87),
        ),
        backgroundColor: Colors.lightBlue.shade100,
        elevation: 2,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: Center(
        child: _isLoading
            ? const CircularProgressIndicator()
            : _error != null
            ? Text(_error!, style: const TextStyle(color: Colors.red))
            : Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 40,
                ),
                margin: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      getFormattedDate(),
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Welcome, ${widget.userName}!',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Showing weather for ${widget.cityName}',
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.black54,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),

                    // ✅ Weather Details
                    Text(
                      '${main?['temp']?.toStringAsFixed(1)}°C • ${condition?.toString().toUpperCase()}',
                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text('💧 Humidity: ${main?['humidity']}%'),
                    Text('🌬️ Wind: ${wind?['speed']} m/s'),

                    const SizedBox(height: 30),

                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ForecastPage(
                              cityName: widget.cityName,
                              userName: widget.userName,
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple.shade100,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'View 5-Day Forecast',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
