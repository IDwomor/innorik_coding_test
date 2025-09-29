import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/weather_provider.dart';
import '../widget/summary_card.dart';
import '../widget/temperature_chart.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<WeatherProvider>(context);
    final screenSize = MediaQuery.of(context).size;
    final isPortrait = screenSize.height > screenSize.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Berlin Temperature (Hourly)"),
        actions: [
          IconButton(
            tooltip: prov.isCelsius ? "Switch to °F" : "Switch to °C",
            icon: Text(
              prov.isCelsius ? "°C" : "°F",
              style: const TextStyle(fontSize: 18),
            ),
            onPressed: prov.toggleUnit,
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (prov.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (prov.error != null) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline,
                      size: 48, color: Colors.redAccent),
                  const SizedBox(height: 8),
                  Text("${prov.error}", textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: prov.fetch,
                    child: const Text("Retry"),
                  ),
                ],
              ),
            );
          }

          final forecast = prov.forecast!;

          if (constraints.maxWidth < 700 || isPortrait) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  SizedBox(
                    height: screenSize.height * 0.45, // dynamic height
                    child: TemperatureChart(
                      forecast: forecast,
                      isCelsius: prov.isCelsius,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SummaryCard(
                    min: prov.minTemp,
                    max: prov.maxTemp,
                    avg: prov.avgTemp,
                    isCelsius: prov.isCelsius,
                  ),
                ],
              ),
            );
          }
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: TemperatureChart(
                    forecast: forecast,
                    isCelsius: prov.isCelsius,
                  ),
                ),
                const SizedBox(width: 16),
                Flexible(
                  flex: 1,
                  child: SummaryCard(
                    min: prov.minTemp,
                    max: prov.maxTemp,
                    avg: prov.avgTemp,
                    isCelsius: prov.isCelsius,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
