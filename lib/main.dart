import 'package:flutter/material.dart';
import 'package:isaac_dwomor/provider/weather_provider.dart';
import 'package:isaac_dwomor/screens/home.dart';
import 'package:isaac_dwomor/service/weather_service.dart';
import 'package:provider/provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';



Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load .env file (from project root). Throws if missing file.
  await dotenv.load(fileName: '.env');

  final apiUrl = dotenv.env['API_URL'];
  if (apiUrl == null || apiUrl.isEmpty) {
    // Fail fast so developer knows config missing
    throw Exception('API_URL not found in .env. Please add it to the .env file.');
  }

  runApp(MyApp(apiUrl: apiUrl));
}

class MyApp extends StatelessWidget {
  final String apiUrl;
  const MyApp({super.key, required this.apiUrl});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => WeatherProvider(service: WeatherService(apiUrl: apiUrl))..fetch(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Berlin Hourly Temperature',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const HomePage(),
      ),
    );
  }
}
