import 'package:material_ui/material_ui.dart';

import '../models/weather.dart';
import '../services/settings_service.dart';
import '../services/weather_service.dart';

class CampusInfoScreen extends StatefulWidget {
  const CampusInfoScreen({super.key});

  @override
  State<CampusInfoScreen> createState() => _CampusInfoScreenState();
}

class _CampusInfoScreenState extends State<CampusInfoScreen> {
  final _service = WeatherService();
  late Future<Weather> _weather;

  @override
  void initState() {
    super.initState();
    _weather = _service.fetchWeather();
  }

  void _reload() {
    setState(() {
      _weather = _service.fetchWeather();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Info'),
        actions: [
          IconButton(
            onPressed: () {
              final theme = ThemeController.instance;
              theme.setDark(theme.mode != ThemeMode.dark);
            },
            icon: const Icon(Icons.brightness_6),
            tooltip: 'Light or dark mode',
          ),
          IconButton(
            onPressed: _reload,
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh weather',
          ),
        ],
      ),
      body: FutureBuilder<Weather>(
        future: _weather,
        builder: (context, snapshot) {
          // 1. Loading
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          // 2. Error
          if (snapshot.hasError) {
            return _buildError(snapshot.error);
          }
          // 3. Data
          return _buildWeather(snapshot.data!);
        },
      ),
    );
  }

  Widget _buildError(Object? error) {
    final message = error is WeatherException
        ? error.message
        : 'Something went wrong. Please try again.';
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Icon(Icons.cloud_off, size: 64),
            const SizedBox(height: 16),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton(onPressed: _reload, child: const Text('Try again')),
          ],
        ),
      ),
    );
  }

  Widget _buildWeather(Weather weather) {
    final text = Theme.of(context).textTheme;
    // A ListView scrolls, so large font sizes do not overflow.
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Text('Campus weather', style: text.titleLarge),
                const SizedBox(height: 12),
                Text('${weather.temperature} °C', style: text.displayMedium),
                Text(weather.description, style: text.titleMedium),
              ],
            ),
          ),
        ),
        Card(
          child: ListTile(
            title: const Text('Humidity'),
            subtitle: Text('${weather.humidity}%'),
          ),
        ),
        Card(
          child: ListTile(
            title: const Text('Wind speed'),
            subtitle: Text('${weather.windSpeed} km/h'),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Weather data by Open-Meteo.com',
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}