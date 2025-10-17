import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import '../providers/providers.dart';
import 'widgets/realtime_card.dart';
import 'widgets/marine_tab.dart';
import 'widgets/forecast_tab.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  String query = 'Lagos,NG'; // default to IP geolocation

  @override
  void initState() {
    super.initState();
    _loadGpsOnce();
  }

  Future<void> _loadGpsOnce() async {
    final pos = await ref.read(positionProvider.future);
    setState(() => query = '${pos.latitude},${pos.longitude}');
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Weather 300'),
          bottom: const TabBar(tabs: [
            Tab(text: 'Real-time'),
            Tab(text: 'Marine & Tide'),
            Tab(text: 'Forecast'),
          ]),
        ),
        body: TabBarView(
          children: [
            RealtimeCard(query: query),
            MarineTab(query: query),
            ForecastTab(query: query),
          ],
        ),
      ),
    );
  }
}