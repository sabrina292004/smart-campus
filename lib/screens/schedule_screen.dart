import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../models/class_item.dart';
import '../services/schedule_storage.dart';
import '../services/settings_service.dart';
import 'class_form_dialog.dart';

/// Returns the English day name for 1 (Monday) to 7 (Sunday).
String dayName(int day) {
  final days = 'Monday,Tuesday,Wednesday,Thursday,Friday,Saturday,Sunday'.split(
    ',',
  );
  if (day < 1 || day > 7) return 'Day $day';
  return days[day - 1];
}

/// Compares two classes by day first, then by time.
int compareClasses(ClassItem a, ClassItem b) {
  final byDay = a.day.compareTo(b.day);
  return byDay != 0 ? byDay : a.time.compareTo(b.time);
}

/// Main offline schedule screen backed by Hive.
class ScheduleScreen extends StatelessWidget {
  /// Creates the schedule screen with no required parameters.
  const ScheduleScreen({super.key});

  /// Shows a short confirmation message at the bottom of the screen.
  void _toast(BuildContext context, String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  /// Opens the form dialog to add a new class or edit an existing one.
  Future<void> _openForm(BuildContext context, ClassItem? current) async {
    final item = await showDialog<ClassItem>(
      context: context,
      builder: (_) => ClassFormDialog(existing: current),
    );
    if (item == null) return;
    current == null ? await addClass(item) : await updateClass(item);
    if (!context.mounted) return;
    _toast(context, current == null ? 'Class added' : 'Class updated');
  }

  /// Asks for confirmation before deleting a class from Hive.
  Future<void> _delete(BuildContext context, ClassItem item) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete this class?'),
        content: const Text('This removes the class from your device.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await deleteClass(item.id);
    if (!context.mounted) return;
    _toast(context, 'Class deleted');
  }

  /// Builds either the empty message or the sorted class list.
  Widget _buildBody(BuildContext context, Box<ClassItem> box) {
    final items = box.values.toList();
    if (items.isEmpty) return _emptyState(context);
    items.sort(compareClasses);
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final showHeader = i == 0 || items[i].day != items[i - 1].day;
        return _classRow(context, items[i], showHeader);
      },
    );
  }

  /// Builds the empty state shown when no classes are saved yet.
  Widget _emptyState(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final style = Theme.of(context).textTheme.titleMedium;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.event_note, size: 64, color: scheme.primary),
            const SizedBox(height: 16),
            Text('No classes yet. Tap + to add one.', style: style),
          ],
        ),
      ),
    );
  }

  /// Builds the day-name header shown above the first class of a day.
  Widget _dayHeader(BuildContext context, int day) {
    final scheme = Theme.of(context).colorScheme;
    final titleStyle = Theme.of(context).textTheme.titleSmall;
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 12, 4, 6),
      child: Text(
        dayName(day),
        style: titleStyle?.copyWith(color: scheme.primary),
      ),
    );
  }

  /// Builds one class card with an optional day header above it.
  Widget _classRow(BuildContext context, ClassItem item, bool showHeader) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showHeader) _dayHeader(context, item.day),
        Card(
          child: ListTile(
            title: Text(item.courseName),
            subtitle: Text('${item.time}  •  ${item.room}'),
            onTap: () => _openForm(context, item),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: 'Delete class',
              onPressed: () => _delete(context, item),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Class Schedule'),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            tooltip: 'Toggle theme',
            onPressed: SettingsService.toggleDarkMode,
          ),
        ],
      ),
      body: ValueListenableBuilder<Box<ClassItem>>(
        valueListenable: scheduleBox.listenable(),
        builder: (_, box, _) => _buildBody(context, box),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(context, null),
        tooltip: 'Add class',
        child: const Icon(Icons.add),
      ),
    );
  }
}
