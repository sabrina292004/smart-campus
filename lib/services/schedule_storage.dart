import 'package:hive_ce_flutter/hive_flutter.dart';

import '../hive/hive_registrar.g.dart';
import '../models/class_item.dart';

/// Name of the local Hive box that stores class items.
const String scheduleBoxName = 'schedule_box';

/// Initializes Hive, registers adapters, and opens the schedule box.
Future<void> initScheduleStorage() async {
  await Hive.initFlutter();
  Hive.registerAdapters();
  await Hive.openBox<ClassItem>(scheduleBoxName);
}

/// Returns the open Hive box containing all saved classes.
Box<ClassItem> get scheduleBox => Hive.box<ClassItem>(scheduleBoxName);

/// Generates a unique string id using the current timestamp.
String createClassId() {
  return DateTime.now().microsecondsSinceEpoch.toString();
}

/// Saves a new class to the local Hive box.
Future<void> addClass(ClassItem item) async {
  await scheduleBox.put(item.id, item);
}

/// Updates an existing class in the local Hive box.
Future<void> updateClass(ClassItem item) async {
  await scheduleBox.put(item.id, item);
}

/// Deletes the class with the given id from the local Hive box.
Future<void> deleteClass(String id) async {
  await scheduleBox.delete(id);
}
