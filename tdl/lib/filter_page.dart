import 'package:flutter/material.dart';

import 'app_buttons.dart';
import 'app_colors.dart';

class FilterPage extends StatelessWidget {
  final String selected;
  const FilterPage({super.key, required this.selected});

  static const items = {
    'All Tasks': Icons.grid_view_rounded,
    'Pending': Icons.radio_button_unchecked,
    'Completed': Icons.check,
    'Today': Icons.calendar_today_outlined,
    'High Priority': Icons.flag,
  };

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Filter Tasks')),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(children: [
            for (final e in items.entries)
              GestureDetector(
                onTap: () => Navigator.pop(context, e.key),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: selected == e.key ? C.light : Colors.transparent,
                    border:
                        selected == e.key ? Border.all(color: C.border) : null,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(children: [
                    Icon(e.value,
                        color: selected == e.key ? C.primary : C.text),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(e.key,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: selected == e.key ? C.primary : C.text,
                          )),
                    ),
                    if (selected == e.key)
                      const Icon(Icons.check, color: C.primary),
                  ]),
                ),
              ),
            const Spacer(),
            OutlineBtn(
                onTap: () => Navigator.pop(context),
                child: const Text('Cancel')),
          ]),
        ),
      );
}