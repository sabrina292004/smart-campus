import 'package:material_ui/material_ui.dart';

import '../screens/schedule_screen.dart';
import '../services/schedule_storage.dart';
import '../services/settings_service.dart';

/// Launches the offline schedule and theme settings standalone for testing.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initScheduleStorage();
  await SettingsService.init();
  runApp(const ScheduleDevApp());
}

/// Minimal Material 3 wrapper app used to test ScheduleScreen alone.
class ScheduleDevApp extends StatelessWidget {
  /// Creates the standalone dev app.
  const ScheduleDevApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: SettingsService.themeMode,
      builder: (_, mode, _) => MaterialApp(
        title: 'Smart Campus Schedule',
        themeMode: mode,
        theme: ThemeData.light(useMaterial3: true),
        darkTheme: ThemeData.dark(useMaterial3: true),
        home: const ScheduleScreen(),
      ),
    );
  }
}
