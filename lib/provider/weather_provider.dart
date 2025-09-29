import 'package:flutter/material.dart';
import 'package:isaac_dwomor/model/hourly_forecast.dart';
import 'package:isaac_dwomor/service/weather_service.dart';

class WeatherProvider extends ChangeNotifier {
  final WeatherService service;

  WeatherProvider({required this.service});

  HourlyForecast? _forecast;
  String? _error;
  bool _isLoading = false;
  bool _isCelsius = true;

  HourlyForecast? get forecast => _forecast;
  String? get error => _error;
  bool get isLoading => _isLoading;
  bool get isCelsius => _isCelsius;

  Future<void> fetch() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final f = await service.fetchHourlyForecast();
      _forecast = f;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void toggleUnit() {
    _isCelsius = !_isCelsius;
    notifyListeners();
  }

  List<double>? get _convertedTemps {
    if (_forecast == null) return null;
    if (_isCelsius) return _forecast!.tempsCelsius;
    return _forecast!.tempsCelsius.map((c) => c * 9 / 5 + 32).toList();
  }

  double? get minTemp {
    final list = _convertedTemps;
    if (list == null || list.isEmpty) return null;
    return list.reduce((a, b) => a < b ? a : b);
  }

  double? get maxTemp {
    final list = _convertedTemps;
    if (list == null || list.isEmpty) return null;
    return list.reduce((a, b) => a > b ? a : b);
  }

  double? get avgTemp {
    final list = _convertedTemps;
    if (list == null || list.isEmpty) return null;
    return list.reduce((a, b) => a + b) / list.length;
  }
}