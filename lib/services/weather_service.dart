import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  final String apiKey = "8d9d2c68494adf820f08018a42015be3";

  Future<dynamic> getweather(String city) async {
    final url = Uri.parse(
      "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load weather data");
    }
  }
}
