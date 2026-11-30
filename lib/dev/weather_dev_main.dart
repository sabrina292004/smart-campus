import 'package:material_ui/material_ui.dart';

import '../screens/campus_info_screen.dart';
import '../services/settings_service.dart';
import '../theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ThemeController.instance.load();
  runApp(
    ListenableBuilder(
      listenable: ThemeController.instance,
      builder: (context, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeController.instance.mode,
        home: const CampusInfoScreen(),
      ),
    ),
  );
}