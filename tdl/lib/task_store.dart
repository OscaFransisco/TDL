import 'package:flutter/material.dart';

import 'database_helper.dart';
import 'task.dart';

/// Daftar task yang ditampilkan di UI (diisi dari database).
final tasks = ValueNotifier<List<Task>>([]);

Future<void> loadTasks() async {
  tasks.value = await DatabaseHelper.instance.getAll();
}

Future<void> addTask(Task t) async {
  await DatabaseHelper.instance.insert(t);
  await loadTasks();
}

Future<void> updateTask(Task t) async {
  await DatabaseHelper.instance.update(t);
  await loadTasks();
}

Future<void> deleteTask(Task t) async {
  if (t.id != null) await DatabaseHelper.instance.delete(t.id!);
  await loadTasks();
}