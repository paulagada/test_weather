import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import '../models/weather_models.dart';
import '../repository/weather_repo.dart';

final weatherRepoProvider = Provider((_) => WeatherRepo());

final positionProvider = FutureProvider<Position>((ref) async {
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) return Future.error('Location service disabled');
  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
  }
  if (permission == LocationPermission.deniedForever) {
    return Future.error('Location permission denied forever');
  }
  return await Geolocator.getCurrentPosition();
});

final realtimeProvider =
FutureProvider.family<RealtimeWeather, String>((ref, query) async {
  final repo = ref.read(weatherRepoProvider);
  return repo.realtime(query: query);
});

final marineProvider =
FutureProvider.family<MarineWithTide, String>((ref, query) async {
  final repo = ref.read(weatherRepoProvider);
  return repo.marine(query: query);
});

final forecastProvider = FutureProvider.family<ForecastResponse, String>(
        (ref, query) async {
      final repo = ref.read(weatherRepoProvider);
      return repo.forecast(query: query, days: 10); // change to 300 when upgraded
    });