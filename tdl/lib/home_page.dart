import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'detail_page.dart';
import 'filter_page.dart';
import 'helpers.dart';
import 'task.dart';
import 'task_form_page.dart';
import 'task_store.dart';
import 'calendar_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String filter = 'All Tasks';

  List<Task> _filtered(List<Task> all) {
    switch (filter) {
      case 'Pending':
        return all.where((t) => !t.done).toList();
      case 'Completed':
        return all.where((t) => t.done).toList();
      case 'Today':
        return all.where((t) => isToday(t.due)).toList();
      case 'High Priority':
        return all.where((t) => t.priority == 'High').toList();
      default:
        return all;
    }
  }

  Widget _stat(IconData i, String n, String l) => Expanded(
        child: Column(children: [
          Icon(i, color: Colors.white, size: 26),
          const SizedBox(height: 6),
          Text(n,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700)),
          Text(l, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        ]),
      );

  Widget _taskTile(Task t) => InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => DetailPage(task: t))),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(14)),
          child: Row(children: [
            GestureDetector(
              onTap: () {
                t.done = !t.done;
                refreshTasks();
              },
              child: Icon(
                t.done ? Icons.check_circle : Icons.radio_button_unchecked,
                color: t.done ? C.primary : C.border,
                size: 28,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child:
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(t.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: t.done ? C.grey : C.text,
                      decoration: t.done ? TextDecoration.lineThrough : null,
                    )),
                if (!t.done) ...[
                  const SizedBox(height: 4),
                  Row(children: [
                    const Icon(Icons.access_time, size: 13, color: C.grey),
                    const SizedBox(width: 4),
                    Text(fmtDue(t.due),
                        style: const TextStyle(color: C.grey, fontSize: 12)),
                  ]),
                ],
              ]),
            ),
            if (t.priority == 'High')
              const Icon(Icons.bookmark, color: C.primary),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: C.primary,
        shape: const CircleBorder(),
        onPressed: () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => const TaskFormPage())),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: C.primary,
        unselectedItemColor: C.grey,
        backgroundColor: Colors.white,
        onTap: (i) {
  if (i == 1) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CalendarPage()),
    );
  } else if (i == 2) {
    Navigator.pushNamed(context, '/settings');
  }
},
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month_outlined), label: 'Calendar'),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined), label: 'Settings'),
        ],
      ),
      body: SafeArea(
        child: ValueListenableBuilder<List<Task>>(
          valueListenable: tasks,
          builder: (_, all, __) {
            final list = _filtered(all);
            final done = all.where((t) => t.done).length;
            return Padding(
              padding: const EdgeInsets.all(20),
              child:
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: const [
                  Expanded(
                    child: Text('Hello, User! 👋',
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: C.text)),
                  ),
                  Icon(Icons.notifications_none, color: C.text),
                ]),
                const SizedBox(height: 4),
                const Text('Have a productive day!',
                    style: TextStyle(color: C.grey)),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: const LinearGradient(
                        colors: [Color(0xFF6C5CE7), Color(0xFF5B4BDB)]),
                  ),
                  child: Row(children: [
                    _stat(Icons.check_circle, '$done', 'Completed'),
                    _stat(Icons.format_list_bulleted, '${all.length - done}',
                        'Pending'),
                    _stat(Icons.today,
                        '${all.where((t) => isToday(t.due)).length}', 'Today'),
                  ]),
                ),
                const SizedBox(height: 22),
                Row(children: [
                  const Expanded(
                    child: Text('My Tasks',
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: C.text)),
                  ),
                  GestureDetector(
                    onTap: () async {
                      final r = await Navigator.push<String>(
                        context,
                        MaterialPageRoute(
                            builder: (_) => FilterPage(selected: filter)),
                      );
                      if (r != null) setState(() => filter = r);
                    },
                    child: const Text('See All ›',
                        style: TextStyle(color: C.primary, fontSize: 13)),
                  ),
                ]),
                const SizedBox(height: 10),
                Expanded(
                  child: list.isEmpty
                      ? const Center(
                          child:
                              Text('No tasks', style: TextStyle(color: C.grey)))
                      : ListView.separated(
                          itemCount: list.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 10),
                          itemBuilder: (_, i) => _taskTile(list[i]),
                        ),
                ),
              ]),
            );
          },
        ),
      ),
    );
  }
}