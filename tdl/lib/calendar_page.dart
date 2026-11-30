import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'detail_page.dart';
import 'helpers.dart';
import 'task.dart';
import 'task_store.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime selected = DateTime.now();

  bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Calendar')),
        body: ValueListenableBuilder<List<Task>>(
          valueListenable: tasks,
          builder: (_, all, __) {
            final list = all.where((t) => _sameDay(t.due, selected)).toList();
            return Column(children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: CalendarDatePicker(
                  initialDate: selected,
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2100),
                  onDateChanged: (d) => setState(() => selected = d),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Tasks on ${selected.day}/${selected.month}/${selected.year}',
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: C.text),
                  ),
                ),
              ),
              Expanded(
                child: list.isEmpty
                    ? const Center(
                        child: Text('No tasks on this date',
                            style: TextStyle(color: C.grey)))
                    : ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: list.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (_, i) {
                          final t = list[i];
                          return InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => DetailPage(task: t)),
                            ),
                            child: Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Row(children: [
                                Icon(
                                  t.done
                                      ? Icons.check_circle
                                      : Icons.radio_button_unchecked,
                                  color: t.done ? C.primary : C.border,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    t.title,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: t.done ? C.grey : C.text,
                                      decoration: t.done
                                          ? TextDecoration.lineThrough
                                          : null,
                                    ),
                                  ),
                                ),
                                Text(
                                  '${two(t.due.hour)}:${two(t.due.minute)}',
                                  style: const TextStyle(
                                      color: C.grey, fontSize: 12),
                                ),
                              ]),
                            ),
                          );
                        },
                      ),
              ),
            ]);
          },
        ),
      );
}