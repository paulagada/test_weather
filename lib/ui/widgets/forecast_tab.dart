import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_weather/models/weather_models.dart';
import '../../providers/providers.dart';

class ForecastTab extends ConsumerWidget {
  final String query;
  const ForecastTab({super.key, required this.query});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(forecastProvider(query));
    return async.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, __) => Center(child: Text('$e')),
      data: (f) {
        final days = f.forecast.forecastday;
        return ListView.builder(
          itemCount: days.length,
          itemBuilder: (_, i) {
            final d = days[i];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: ListTile(
                leading: Image.network('https:${d.day.condition.icon}'),
                title: Text(formatDate(d.date)),
                subtitle: Text(
                    '↑ ${d.day.maxtempC} °C   ↓ ${d.day.mintempC} °C   💧 ${d.day.totalprecipMm} mm'),
                trailing: Text('${d.day.avgtempC} °C',
                    style: const TextStyle(fontSize: 20)),
              ),
            );
          },
        );
      },
    );
  }
}