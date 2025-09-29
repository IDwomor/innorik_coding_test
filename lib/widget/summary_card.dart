import 'package:flutter/material.dart';

class SummaryCard extends StatelessWidget {
  final double? min;
  final double? max;
  final double? avg;
  final bool isCelsius;

  const SummaryCard({
    super.key,
    this.min,
    this.max,
    this.avg,
    required this.isCelsius,
  });

  @override
  Widget build(BuildContext context) {
    final unit = isCelsius ? "°C" : "°F";
    String fmt(double? v) => v == null ? "—" : "${v.toStringAsFixed(1)} $unit";

    final size = MediaQuery.of(context).size;
    final textScale = MediaQuery.of(context).textScaleFactor;

    // Adjust font sizes relative to screen width
    final isSmallScreen = size.width < 400;
    final baseFont = isSmallScreen ? 12.0 : 14.0;
    final titleFont = isSmallScreen ? 16.0 : 18.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: EdgeInsets.all(isSmallScreen ? 12.0 : 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Summary",
                  style: TextStyle(
                    fontSize: titleFont * textScale,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                _buildRow("Minimum", fmt(min), baseFont, textScale),
                const SizedBox(height: 8),
                _buildRow("Maximum", fmt(max), baseFont, textScale),
                const SizedBox(height: 8),
                _buildRow("Average", fmt(avg), baseFont, textScale),
                const SizedBox(height: 16),
                Text(
                  "Data source: Open-Meteo",
                  style: TextStyle(
                    fontSize: (baseFont - 2) * textScale,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildRow(
      String label, String value, double baseFont, double textScale) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(fontSize: baseFont * textScale, color: Colors.black87)),
        Text(value,
            style: TextStyle(fontSize: baseFont * textScale, fontWeight: FontWeight.w500)),
      ],
    );
  }
}
