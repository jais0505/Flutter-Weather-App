import 'package:flutter/material.dart';
import 'package:weather_app/services/weather_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final WeatherService _service = WeatherService();
  Map<String, dynamic>? weather;

  void fetchWeather() async {
    final data = await _service.getweather("Kochi");
    setState(() {
      weather = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade100, Colors.blue.shade700],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: weather == null
            ? Center(
                child: ElevatedButton(
                  onPressed: fetchWeather,
                  child: const Text("Get Weather"),
                ),
              )
            : _buildWeatherUI(),
      ),
    );
  }

  Widget _buildWeatherUI() {
    final city = weather!["name"];
    final description = weather!["weather"][0]["description"];
    final tempKelvin = weather!["main"]["temp"];
    final tempCelsius = tempKelvin - 273.15;

    final humidity = weather!["main"]["humidity"];
    final windSpeed = weather!["wind"]["speed"];
    final feelsLike = weather!["main"]["feels_like"] - 273.15;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.wb_sunny_rounded, size: 90, color: Colors.yellow),

        const SizedBox(height: 20),

        Text(
          city,
          style: const TextStyle(
            fontSize: 32,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        Text(
          description,
          style: const TextStyle(fontSize: 20, color: Colors.white70),
        ),

        const SizedBox(height: 40),

        Text(
          '${tempCelsius.toStringAsFixed(1)}°C',
          style: const TextStyle(
            fontSize: 70,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        const SizedBox(height: 30),

        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              const Text(
                "Additional Info",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      const Icon(Icons.water_drop, color: Colors.white),
                      const SizedBox(height: 4),
                      Text(
                        "Humidity: $humidity%",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      const Icon(Icons.air, color: Colors.white),
                      const SizedBox(height: 4),
                      Text(
                        "Wind: ${windSpeed}m/s",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      const Icon(Icons.thermostat, color: Colors.white),
                      const SizedBox(height: 4),
                      Text(
                        "Feels: ${feelsLike.toStringAsFixed(1)}°C",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
