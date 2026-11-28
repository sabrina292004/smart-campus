/// Represents one class entry in the student's weekly schedule.
class ClassItem {
  /// Unique id for this class.
  final String id;

  /// Name of the course.
  final String courseName;

  /// Day of the week from 1 (Monday) to 7 (Sunday).
  final int day;

  /// Start time formatted as "HH:mm".
  final String time;

  /// Classroom or building name.
  final String room;

  /// Creates a new class item with all required fields.
  ClassItem({
    required this.id,
    required this.courseName,
    required this.day,
    required this.time,
    required this.room,
  });
}
