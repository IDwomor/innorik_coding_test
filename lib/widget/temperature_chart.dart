import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:isaac_dwomor/model/hourly_forecast.dart';

class TemperatureChart extends StatelessWidget {
  final HourlyForecast forecast;
  final bool isCelsius;

  const TemperatureChart(
      {super.key, required this.forecast, required this.isCelsius});

  @override
  Widget build(BuildContext context) {
    final temps = isCelsius
        ? forecast.tempsCelsius
        : forecast.tempsCelsius.map((c) => c * 9 / 5 + 32).toList();
    final spots = <FlSpot>[];
    for (var i = 0; i < temps.length; i++) {
      spots.add(FlSpot(i.toDouble(), temps[i]));
    }

    final minY =
        (temps.isNotEmpty ? temps.reduce((a, b) => a < b ? a : b) - 2 : 0.0);
    final maxY =
        (temps.isNotEmpty ? temps.reduce((a, b) => a > b ? a : b) + 2 : 10.0);

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Expanded(
              child: LineChart(
                LineChartData(
                  minY: minY,
                  maxY: maxY,
                  minX: 0,
                  maxX: (spots.isNotEmpty ? spots.length - 1 : 0).toDouble(),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        interval: (spots.length / 5).clamp(1, double.infinity),
                        getTitlesWidget: (value, meta) {
                          final idx = value.toInt();
                          if (idx < 0 || idx >= forecast.times.length) {
                            return const SizedBox.shrink();
                          }
                          final dt = forecast.times[idx];
                          final fmt = DateFormat("HH:mm"); // shorter format
                          return SideTitleWidget(
                            axisSide: meta.axisSide,
                            space: 6, // spacing from axis
                            child: Transform.rotate(
                              angle: -0.5, // about -30 degrees
                              child: Text(
                                fmt.format(dt),
                                style: const TextStyle(fontSize: 11, color: Colors.black54),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 48,
                        interval: ((maxY - minY) / 5),
                        getTitlesWidget: (value, meta) {
                          return Text(
                            "${value.toStringAsFixed(0)}°",
                            style: const TextStyle(fontSize: 11, color: Colors.black87),
                          );
                        },
                      ),
                    ),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  gridData: const FlGridData(show: true),
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      dotData: const FlDotData(show: false),
                      belowBarData: BarAreaData(
                          show: true,
                          gradient: LinearGradient(
                              colors: [
                                Colors.blue.withOpacity(0.2),
                                Colors.transparent
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Align(
                alignment: Alignment.centerLeft,
                child: Text("Unit: ${isCelsius ? "°C" : "°F"}",
                    style: const TextStyle(fontSize: 12, color: Colors.grey))),
          ],
        ),
      ),
    );
  }
}
