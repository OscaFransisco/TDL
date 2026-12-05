import 'package:flutter/material.dart';

import 'app_buttons.dart';
import 'app_colors.dart';
import 'helpers.dart';
import 'task.dart';
import 'task_form_page.dart';
import 'task_store.dart';

class DetailPage extends StatelessWidget {
  final Task task;
  const DetailPage({super.key, required this.task});

  Widget _row(IconData i, String l, Widget v) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(children: [
          Icon(i, size: 20),
          const SizedBox(width: 14),
          Expanded(child: Text(l)),
          v,
        ]),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => TaskFormPage(task: task)),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              await deleteTask(task);
              if (context.mounted) Navigator.pop(context);
            },
          ),
        ]),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: C.primary, width: 2.5),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(task.title,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.w800)),
              ),
            ]),
            const SizedBox(height: 20),
            _row(Icons.calendar_today_outlined, 'Due Date',
                Text(fmtDue(task.due, sep: ', '))),
            _row(Icons.notifications_none, 'Reminder', Text(task.reminder)),
            _row(
              Icons.flag,
              'Priority',
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                    color: C.light, borderRadius: BorderRadius.circular(12)),
                child: Text(task.priority,
                    style: const TextStyle(
                        color: C.primary, fontWeight: FontWeight.w600)),
              ),
            ),
            const Divider(),
            const SizedBox(height: 8),
            const Text('Description',
                style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(task.description.isEmpty ? '-' : task.description),
            const Spacer(),
            PrimaryButton('Mark as Done', () async {
              task.done = true;
              await updateTask(task);
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, '/done');
              }
            }),
          ]),
        ),
      );
}