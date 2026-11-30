class Task {
  String title, description, reminder, priority;
  DateTime due;
  bool done;

  Task({
    required this.title,
    required this.due,
    this.description = '',
    this.reminder = '10 min before',
    this.priority = 'Medium',
    this.done = false,
  });
}