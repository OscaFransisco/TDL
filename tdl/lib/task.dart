class Task {
  int? id;
  String title, description, reminder, priority;
  DateTime due;
  bool done;

  Task({
    this.id,
    required this.title,
    required this.due,
    this.description = '',
    this.reminder = '10 min before',
    this.priority = 'Medium',
    this.done = false,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'description': description,
        'reminder': reminder,
        'priority': priority,
        'due': due.millisecondsSinceEpoch,
        'done': done ? 1 : 0,
      };

  factory Task.fromMap(Map<String, dynamic> m) => Task(
        id: m['id'] as int?,
        title: m['title'] as String,
        description: (m['description'] ?? '') as String,
        reminder: (m['reminder'] ?? 'None') as String,
        priority: (m['priority'] ?? 'Medium') as String,
        due: DateTime.fromMillisecondsSinceEpoch(m['due'] as int),
        done: (m['done'] as int) == 1,
      );
}