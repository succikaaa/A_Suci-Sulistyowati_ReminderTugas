enum TaskPriority { low, medium, high }

enum TaskCategory { kuliah, harian, proyek, lainnya }

class Task {
  final String id;
  String title;
  String description;
  DateTime deadline;
  TaskPriority priority;
  TaskCategory category;
  bool isDone;
  final DateTime createdAt;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.deadline,
    required this.priority,
    required this.category,
    this.isDone = false,
    required this.createdAt,
  });

  String get priorityLabel {
    switch (priority) {
      case TaskPriority.low:
        return 'Rendah';
      case TaskPriority.medium:
        return 'Sedang';
      case TaskPriority.high:
        return 'Tinggi';
    }
  }

  String get categoryLabel {
    switch (category) {
      case TaskCategory.kuliah:
        return 'Kuliah';
      case TaskCategory.harian:
        return 'Harian';
      case TaskCategory.proyek:
        return 'Proyek';
      case TaskCategory.lainnya:
        return 'Lainnya';
    }
  }

  bool get isOverdue => !isDone && deadline.isBefore(DateTime.now());
}
