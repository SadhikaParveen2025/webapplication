import 'package:flutter/material.dart';
import 'login_page.dart';
import 'weather_screen.dart'; // Make sure this file exists

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const LoginPage(),
      onGenerateRoute: (settings) {
        if (settings.name == '/weather') {
          final args = settings.arguments;
          if (args is String) {
            return MaterialPageRoute(
              builder: (context) => WeatherScreen(city: args),
            );
          } else {
            return _errorRoute("Invalid arguments for /weather");
          }
        }
        return _errorRoute("Route not found");
      },
    );
  }

  // Optional: Simple error route
  Route _errorRoute(String message) {
    return MaterialPageRoute(
      builder: (context) => Scaffold(
        appBar: AppBar(title: const Text("Error")),
        body: Center(
          child: Text(message, style: const TextStyle(fontSize: 18)),
        ),
      ),
    );
  }
}
