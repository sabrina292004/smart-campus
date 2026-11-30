/// One campus announcement.
class Announcement {
  final String id;
  final String title;
  final String body;
  final int timestamp;

  const Announcement({
    required this.id,
    required this.title,
    required this.body,
    required this.timestamp,
  });

  factory Announcement.fromMap(String id, Map<dynamic, dynamic> data) {
    return Announcement(
      id: id,
      title: data['title']?.toString() ?? '',
      body: data['body']?.toString() ?? '',
      timestamp: (data['timestamp'] as num?)?.toInt() ?? 0,
    );
  }
}