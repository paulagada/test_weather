import 'package:intl/intl.dart';

/* -----------------------------------------------------------
 * Real-time weather
 * ----------------------------------------------------------- */
class RealtimeWeather {
  final Location location;
  final Current current;

  RealtimeWeather({required this.location, required this.current});

  factory RealtimeWeather.fromJson(Map<String, dynamic> j) => RealtimeWeather(
    location: Location.fromJson(j['location']),
    current: Current.fromJson(j['current']),
  );

  Map<String, dynamic> toJson() => {
    'location': location.toJson(),
    'current': current.toJson(),
  };
}

class Location {
  final String name, region, country, tzId;
  final double lat, lon;
  final int localtimeEpoch;

  Location({
    required this.name,
    required this.region,
    required this.country,
    required this.lat,
    required this.lon,
    required this.tzId,
    required this.localtimeEpoch,
  });

  factory Location.fromJson(Map<String, dynamic> j) => Location(
    name: j['name'],
    region: j['region'],
    country: j['country'],
    lat: j['lat'].toDouble(),
    lon: j['lon'].toDouble(),
    tzId: j['tz_id'],
    localtimeEpoch: j['localtime_epoch'],
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'region': region,
    'country': country,
    'lat': lat,
    'lon': lon,
    'tz_id': tzId,
    'localtime_epoch': localtimeEpoch,
  };
}

class Current {
  final double tempC, tempF, windKph, feelslikeC, visKm, uv;
  final int humidity;
  final Condition condition;

  Current({
    required this.tempC,
    required this.tempF,
    required this.windKph,
    required this.humidity,
    required this.feelslikeC,
    required this.visKm,
    required this.uv,
    required this.condition,
  });

  factory Current.fromJson(Map<String, dynamic> j) => Current(
    tempC: j['temp_c'].toDouble(),
    tempF: j['temp_f'].toDouble(),
    windKph: j['wind_kph'].toDouble(),
    humidity: j['humidity'],
    feelslikeC: j['feelslike_c'].toDouble(),
    visKm: j['vis_km'].toDouble(),
    uv: j['uv'].toDouble(),
    condition: Condition.fromJson(j['condition']),
  );

  Map<String, dynamic> toJson() => {
    'temp_c': tempC,
    'temp_f': tempF,
    'wind_kph': windKph,
    'humidity': humidity,
    'feelslike_c': feelslikeC,
    'vis_km': visKm,
    'uv': uv,
    'condition': condition.toJson(),
  };
}

class Condition {
  final String text, icon;

  Condition({required this.text, required this.icon});

  factory Condition.fromJson(Map<String, dynamic> j) =>
      Condition(text: j['text'], icon: j['icon']);

  Map<String, dynamic> toJson() => {'text': text, 'icon': icon};
}

/* -----------------------------------------------------------
 * Marine + Tide
 * ----------------------------------------------------------- */
class MarineWithTide {
  final Location location;
  final List<MarineDay> marineForecast;
  final Map<String, dynamic> rawJson;

  MarineWithTide({required this.location, required this.marineForecast, required this.rawJson,});

  factory MarineWithTide.fromJson(Map<String, dynamic> j) => MarineWithTide(
    location: Location.fromJson(j['location']),
    marineForecast: (j['forecast']['forecastday'] as List)
        .map((e) => MarineDay.fromJson(e))
        .toList(),
    rawJson: j,
  );

  Map<String, dynamic> toJson() => {
    'location': location.toJson(),
    'forecast': {'forecastday': marineForecast.map((e) => e.toJson()).toList()},
  };
}

class MarineDay {
  final String date;
  final List<MarineHour> hour;

  MarineDay({required this.date, required this.hour});

  factory MarineDay.fromJson(Map<String, dynamic> j) => MarineDay(
    date: j['date'],
    hour: (j['hour'] as List).map((e) => MarineHour.fromJson(e)).toList(),
  );

  Map<String, dynamic> toJson() => {
    'date': date,
    'hour': hour.map((e) => e.toJson()).toList(),
  };
}

class MarineHour {
  final String time;
  final double? swellHeightM, swellPeriodS, waterTempC, tideHeightM;

  MarineHour({
    required this.time,
    this.swellHeightM,
    this.swellPeriodS,
    this.waterTempC,
    this.tideHeightM,
  });

  factory MarineHour.fromJson(Map<String, dynamic> j) => MarineHour(
    time: j['time'],
    swellHeightM: (j['swell_height_m'] as num?)?.toDouble(),
    swellPeriodS: (j['swell_period_s'] as num?)?.toDouble(),
    waterTempC: (j['water_temp_c'] as num?)?.toDouble(),
    tideHeightM: (j['tide_height_m'] as num?)?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    'time': time,
    'swell_height_m': swellHeightM,
    'swell_period_s': swellPeriodS,
    'water_temp_c': waterTempC,
    'tide_height_m': tideHeightM,
  };
}

/* -----------------------------------------------------------
 * Forecast (daily + hourly)
 * ----------------------------------------------------------- */
class ForecastResponse {
  final Location location;
  final Forecast forecast;

  ForecastResponse({required this.location, required this.forecast});

  factory ForecastResponse.fromJson(Map<String, dynamic> j) => ForecastResponse(
    location: Location.fromJson(j['location']),
    forecast: Forecast.fromJson(j['forecast']),
  );

  Map<String, dynamic> toJson() => {
    'location': location.toJson(),
    'forecast': forecast.toJson(),
  };
}

class Forecast {
  final List<ForecastDay> forecastday;

  Forecast({required this.forecastday});

  factory Forecast.fromJson(Map<String, dynamic> j) => Forecast(
    forecastday: (j['forecastday'] as List)
        .map((e) => ForecastDay.fromJson(e))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'forecastday': forecastday.map((e) => e.toJson()).toList(),
  };
}

class ForecastDay {
  final String date;
  final Day day;
  final List<ForecastHour> hour;

  ForecastDay({required this.date, required this.day, required this.hour});

  factory ForecastDay.fromJson(Map<String, dynamic> j) => ForecastDay(
    date: j['date'],
    day: Day.fromJson(j['day']),
    hour: (j['hour'] as List).map((e) => ForecastHour.fromJson(e)).toList(),
  );

  Map<String, dynamic> toJson() => {
    'date': date,
    'day': day.toJson(),
    'hour': hour.map((e) => e.toJson()).toList(),
  };
}

class Day {
  final double maxtempC, mintempC, avgtempC, maxwindKph, totalprecipMm, uv;
  final Condition condition;

  Day({
    required this.maxtempC,
    required this.mintempC,
    required this.avgtempC,
    required this.maxwindKph,
    required this.totalprecipMm,
    required this.uv,
    required this.condition,
  });

  factory Day.fromJson(Map<String, dynamic> j) => Day(
    maxtempC: j['maxtemp_c'].toDouble(),
    mintempC: j['mintemp_c'].toDouble(),
    avgtempC: j['avgtemp_c'].toDouble(),
    maxwindKph: j['maxwind_kph'].toDouble(),
    totalprecipMm: j['totalprecip_mm'].toDouble(),
    uv: j['uv'].toDouble(),
    condition: Condition.fromJson(j['condition']),
  );

  Map<String, dynamic> toJson() => {
    'maxtemp_c': maxtempC,
    'mintemp_c': mintempC,
    'avgtemp_c': avgtempC,
    'maxwind_kph': maxwindKph,
    'totalprecip_mm': totalprecipMm,
    'uv': uv,
    'condition': condition.toJson(),
  };
}

class ForecastHour {
  final String time;
  final double tempC, tempF, windKph;
  final int humidity;
  final Condition condition;

  ForecastHour({
    required this.time,
    required this.tempC,
    required this.tempF,
    required this.windKph,
    required this.humidity,
    required this.condition,
  });

  factory ForecastHour.fromJson(Map<String, dynamic> j) => ForecastHour(
    time: j['time'],
    tempC: j['temp_c'].toDouble(),
    tempF: j['temp_f'].toDouble(),
    windKph: j['wind_kph'].toDouble(),
    humidity: j['humidity'],
    condition: Condition.fromJson(j['condition']),
  );

  Map<String, dynamic> toJson() => {
    'time': time,
    'temp_c': tempC,
    'temp_f': tempF,
    'wind_kph': windKph,
    'humidity': humidity,
    'condition': condition.toJson(),
  };
}

/* -----------------------------------------------------------
 * Helpers
 * ----------------------------------------------------------- */
String formatDate(String iso) => DateFormat.MMMd().format(DateTime.parse(iso));

String formatTime(String iso) => DateFormat.Hm().format(DateTime.parse(iso));
