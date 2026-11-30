import 'package:firebase_database/firebase_database.dart';

import '../models/announcement.dart';

/// Reads and writes announcements in the Realtime Database.
class AnnouncementService {
  final _ref = FirebaseDatabase.instance.ref('announcements');

  /// Sends a new list every time the data changes (newest first).
  Stream<List<Announcement>> watch() {
    return _ref.onValue.map((event) {
      final list = event.snapshot.children
          .map((child) => Announcement.fromMap(
                child.key!,
                child.value as Map<dynamic, dynamic>,
              ))
          .toList();
      list.sort((a, b) => b.timestamp.compareTo(a.timestamp));
      return list;
    });
  }

  Future<void> add(String title, String body) {
    return _ref.push().set({
      'title': title,
      'body': body,
      'timestamp': ServerValue.timestamp,
    });
  }

  Future<void> update(String id, String title, String body) {
    return _ref.child(id).update({'title': title, 'body': body});
  }

  Future<void> delete(String id) => _ref.child(id).remove();
}