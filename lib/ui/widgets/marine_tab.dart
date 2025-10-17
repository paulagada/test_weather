import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_weather/providers/providers.dart';

class MarineTab extends ConsumerWidget {
  final String query;
  const MarineTab({super.key, required this.query});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(marineProvider(query));

    return async.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('$e')),
      data: (m) {
        // raw JSON -> flat tide list
        final tideList = extractTides(m.rawJson);

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Tide forecast – ${m.location.name}',
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 12),
                    if (tideList.isEmpty)
                      const Text('No tide data available.')
                    else
                      ...tideList.map((t) => _tideRow(t)),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _tideRow(Tide t) => ListTile(
    dense: true,
    leading: Icon(
      t.type == 'HIGH' ? Icons.water_drop : Icons.water_drop_outlined,
      color: t.type == 'HIGH' ? Colors.blue : Colors.grey,
    ),
    title: Text('${t.height} m'),
    subtitle: Text(t.time),
    trailing: Chip(label: Text(t.type)),
  );
}

class Tide {
  final String time;
  final String height;
  final String type;

  Tide({required this.time, required this.height, required this.type});

  factory Tide.fromJson(Map<String, dynamic> j) => Tide(
    time: j['tide_time'],
    height: j['tide_height_mt'],
    type: j['tide_type'],
  );
}

List<Tide> extractTides(Map<String, dynamic> json) {
  final days = json['forecast']['forecastday'] as List;
  if (days.isEmpty) return [];

  final tidesBlock = days.first['day']['tides'] as List?;
  if (tidesBlock == null || tidesBlock.isEmpty) return [];

  return tidesBlock
      .cast<Map<String, dynamic>>()
      .map((tb) => tb['tide'] as List)
      .expand((tideList) => tideList.cast<Map<String, dynamic>>())
      .map<Tide>((t) => Tide.fromJson(t))
      .toList();
}