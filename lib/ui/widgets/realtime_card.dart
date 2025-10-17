import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/providers.dart';

class RealtimeCard extends ConsumerWidget {
  final String query;
  const RealtimeCard({super.key, required this.query});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(realtimeProvider(query));
    return async.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, __) => Center(child: Text('$e')),
      data: (w) {
        final c = w.current;
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('${w.location.name}, ${w.location.country}',
                      style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  Image.network('https:${c.condition.icon}', scale: 0.8),
                  Text('${c.tempC} °C', style: const TextStyle(fontSize: 48)),
                  Text(c.condition.text),
                  const SizedBox(height: 12),
                  _row('Feels like', '${c.feelslikeC} °C'),
                  _row('Humidity', '${c.humidity} %'),
                  _row('Wind', '${c.windKph} km/h'),
                  _row('Visibility', '${c.visKm} km'),
                  _row('UV', '${c.uv}'),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _row(String label, String value) =>
      Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(label), Text(value, style: const TextStyle(fontWeight: FontWeight.bold))]));
}