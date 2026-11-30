import 'package:flutter/material.dart';

import 'app_buttons.dart';
import 'app_colors.dart';
import 'helpers.dart';
import 'task.dart';
import 'task_store.dart';

class TaskFormPage extends StatefulWidget {
  final Task? task;
  const TaskFormPage({super.key, this.task});

  @override
  State<TaskFormPage> createState() => _TaskFormPageState();
}

class _TaskFormPageState extends State<TaskFormPage> {
  late final TextEditingController title =
      TextEditingController(text: widget.task?.title ?? '');
  late final TextEditingController desc =
      TextEditingController(text: widget.task?.description ?? '');
  late DateTime? due = widget.task?.due;
  late String reminder = widget.task?.reminder ?? 'None';
  late String priority = widget.task?.priority ?? 'Medium';

  bool get isEdit => widget.task != null;

  @override
  void dispose() {
    title.dispose();
    desc.dispose();
    super.dispose();
  }

  Future<void> _choose(String heading, List<String> opts, String cur,
      ValueChanged<String> onPick) async {
    final r = await showModalBottomSheet<String>(
      context: context,
      builder: (_) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(heading,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          ),
          for (final o in opts)
            ListTile(
              title: Text(o),
              trailing:
                  o == cur ? const Icon(Icons.check, color: C.primary) : null,
              onTap: () => Navigator.pop(context, o),
            ),
        ]),
      ),
    );
    if (r != null) setState(() => onPick(r));
  }

  Widget _row(IconData i, String label, String value, VoidCallback onTap,
          {bool chip = false}) =>
      InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(children: [
            Icon(i, size: 20, color: C.text),
            const SizedBox(width: 14),
            Expanded(child: Text(label)),
            chip
                ? Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                        color: C.light, borderRadius: BorderRadius.circular(12)),
                    child: Text(value,
                        style: const TextStyle(
                            color: C.primary, fontWeight: FontWeight.w600)),
                  )
                : Text(value, style: const TextStyle(color: C.grey)),
            const SizedBox(width: 4),
            const Icon(Icons.chevron_right, size: 18, color: C.grey),
          ]),
        ),
      );

  void _save() {
    if (title.text.trim().isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Title is required')));
      return;
    }
    final d = due ?? DateTime.now();
    if (isEdit) {
      final t = widget.task!;
      t.title = title.text.trim();
      t.description = desc.text.trim();
      t.due = d;
      t.reminder = reminder;
      t.priority = priority;
      refreshTasks();
    } else {
      tasks.value = [
        ...tasks.value,
        Task(
          title: title.text.trim(),
          description: desc.text.trim(),
          due: d,
          reminder: reminder,
          priority: priority,
        ),
      ];
    }
    Navigator.pop(context);
  }

  OutlineInputBorder get _border => OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: C.border),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(isEdit ? 'Edit Task' : 'Add Task')),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: ListView(children: [
            TextField(
              controller: title,
              decoration: InputDecoration(
                hintText: 'Enter task title...',
                prefixIcon:
                    isEdit ? null : const Icon(Icons.list, color: C.grey),
                filled: true,
                fillColor: Colors.white,
                border: _border,
                enabledBorder: _border,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: desc,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Description (optional)',
                filled: true,
                fillColor: Colors.white,
                border: _border,
                enabledBorder: _border,
              ),
            ),
            const SizedBox(height: 12),
            _row(
              Icons.calendar_today_outlined,
              'Due Date',
              due == null ? 'Select date' : fmtDue(due!, sep: ', '),
              () async {
                final r = await pickDateTime(context, due ?? DateTime.now());
                if (r != null) setState(() => due = r);
              },
            ),
            const Divider(height: 1),
            _row(
              Icons.notifications_none,
              'Reminder',
              reminder,
              () => _choose(
                'Reminder',
                ['None', '5 min before', '10 min before', '30 min before', '1 hour before'],
                reminder,
                (v) => reminder = v,
              ),
            ),
            const Divider(height: 1),
            _row(
              Icons.flag,
              'Priority',
              priority,
              () => _choose('Priority', ['Low', 'Medium', 'High'], priority,
                  (v) => priority = v),
              chip: isEdit,
            ),
            const SizedBox(height: 24),
            PrimaryButton(isEdit ? 'Save Changes' : 'Add Task', _save),
          ]),
        ),
      );
}