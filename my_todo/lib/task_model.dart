enum Priority { high, medium, low }

class Task {
  final String title;
  final String description;
  final String fromTime;
  final String toTime;
  final Priority priority;

  Task({
    required this.title,
    required this.description,
    required this.fromTime,
    required this.toTime,
    required this.priority,
  });
}
