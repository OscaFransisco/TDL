import 'package:flutter/material.dart';

String two(int n) => n.toString().padLeft(2, '0');

bool isToday(DateTime d) {
  final n = DateTime.now();
  return d.year == n.year && d.month == n.month && d.day == n.day;
}

String fmtDue(DateTime d, {String sep = ' • '}) {
  final date = isToday(d) ? 'Today' : '${d.day}/${d.month}/${d.year}';
  return '$date$sep${two(d.hour)}:${two(d.minute)}';
}

Future<DateTime?> pickDateTime(BuildContext ctx, DateTime initial) async {
  final d = await showDatePicker(
    context: ctx,
    initialDate: initial,
    firstDate: DateTime(2020),
    lastDate: DateTime(2100),
  );
  if (d == null || !ctx.mounted) return null;
  final t = await showTimePicker(
    context: ctx,
    initialTime: TimeOfDay.fromDateTime(initial),
  );
  if (t == null) return null;
  return DateTime(d.year, d.month, d.day, t.hour, t.minute);
}