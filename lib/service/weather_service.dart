import 'dart:io';

import "../model/hourly_forecast.dart";
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HttpException implements Exception {
  final String message;
  HttpException(this.message);
  @override
  String toString() => message;
}

class WeatherService {
  final String apiUrl;

  WeatherService({required this.apiUrl});

  Future<HourlyForecast> fetchHourlyForecast() async {
    try {
      final uri = Uri.parse(apiUrl);
      final response = await http.get(uri);

      if (response.statusCode != 200) {
        throw HttpException(
            'Failed to load forecast (status ${response.statusCode})');
      }

      final Map<String, dynamic> decoded =
          jsonDecode(response.body) as Map<String, dynamic>;
      return HourlyForecast.fromJson(decoded);
    } on SocketException {
      throw HttpException(
          'No Internet connection. Please connect to a network.');
    } on FormatException {
      throw HttpException('Invalid response format from server.');
    }
  }
}
