import 'package:material_ui/material_ui.dart';

import '../screens/schedule_screen.dart';
import '../services/schedule_storage.dart';

/// Launches the offline schedule screen standalone for testing.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initScheduleStorage();
  runApp(const ScheduleDevApp());
}

/// Minimal Material 3 wrapper app used to test ScheduleScreen alone.
class ScheduleDevApp extends StatelessWidget {
  /// Creates the standalone dev app.
  const ScheduleDevApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Campus Schedule',
      theme: ThemeData(useMaterial3: true),
      home: const ScheduleScreen(),
    );
  }
}
