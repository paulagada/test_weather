import 'package:dio/dio.dart';
import '../api_key.dart';
import '../models/weather_models.dart';

class WeatherRepo {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://api.weatherapi.com/v1',
    queryParameters: {'key': weatherApiKey},
  ));

  Future<RealtimeWeather> realtime({required String query}) async {
    final r = await _dio.get('/current.json', queryParameters: {'q': query});
    return RealtimeWeather.fromJson(r.data);
  }

  Future<MarineWithTide> marine({required String query}) async {
    final r = await _dio.get('/marine.json', queryParameters: {'q': query});
    print("PAUL!!!!!!!!! + ${r.data}");
    return MarineWithTide.fromJson(r.data);
  }

  Future<ForecastResponse> forecast(
      {required String query, required int days}) async {
    final r = await _dio.get('/forecast.json',
        queryParameters: {'q': query, 'days': days, 'aqi': 'no', 'alerts': 'no'});
    return ForecastResponse.fromJson(r.data);
  }
}