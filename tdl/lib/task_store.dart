import 'package:flutter/material.dart';

import 'task.dart';

/// Penyimpanan task di memori (hilang saat aplikasi ditutup).
final tasks = ValueNotifier<List<Task>>([
  Task(
    title: 'Belajar untuk ujian',
    due: DateTime.now().copyWith(hour: 10, minute: 0),
    priority: 'High',
    description: 'Review materi sistem informasi.',
  ),
  Task(
    title: 'Olahraga pagi',
    due: DateTime.now().copyWith(hour: 6, minute: 0),
    done: true,
  ),
  Task(title: 'Baca buku', due: DateTime.now().copyWith(hour: 19, minute: 0)),
]);

void refreshTasks() => tasks.value = [...tasks.value];