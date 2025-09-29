import 'dart:convert';
import 'package:flutter/material.dart';


class HourlyForecast {
  final List<DateTime> times;
  final List<double> tempsCelsius;

  HourlyForecast({required this.times, required this.tempsCelsius});

  factory HourlyForecast.fromJson(Map<String, dynamic> json) {
    final hourly = json["hourly"];
    if (hourly == null) throw const FormatException("Missing hourly in response");

    final List<dynamic> timeList = hourly["time"];
    final List<dynamic> tempList = hourly["temperature_2m"];

    if (timeList.length != tempList.length) {
      throw const FormatException("Mismatched lengths for time and temperature arrays");
    }

    final times = timeList.map<DateTime>((t) => DateTime.parse(t)).toList();
    final temps = tempList.map<double>((t) => (t as num).toDouble()).toList();

    return HourlyForecast(times: times, tempsCelsius: temps);
  }
}