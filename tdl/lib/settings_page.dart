import 'package:flutter/material.dart';

import 'app_colors.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notif = true;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Settings')),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          Row(children: [
            const CircleAvatar(
              radius: 30,
              backgroundColor: Color(0xFFD9D3F7),
              child: Icon(Icons.person, size: 34, color: C.primary),
            ),
            const SizedBox(width: 14),
            const Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('User',
                        style: TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 16)),
                    Text('user@email.com',
                        style: TextStyle(color: C.grey, fontSize: 13)),
                  ]),
            ),
            const Icon(Icons.chevron_right),
          ]),
          const Divider(height: 32),
          ListTile(
            leading: const Icon(Icons.notifications_none),
            title: const Text('Notifications'),
            trailing: Switch(
              value: notif,
              activeColor: Colors.white,
              activeTrackColor: C.primary,
              onChanged: (v) => setState(() => notif = v),
            ),
          ),
          const ListTile(
            leading: Icon(Icons.wb_sunny_outlined),
            title: Text('Appearance'),
            trailing: Row(mainAxisSize: MainAxisSize.min, children: [
              Text('Light Mode', style: TextStyle(color: C.grey)),
              Icon(Icons.chevron_right),
            ]),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About App'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => showAboutDialog(
              context: context,
              applicationName: 'To Do List',
              applicationVersion: '1.0.0',
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Log Out', style: TextStyle(color: Colors.red)),
            onTap: () => Navigator.pushNamedAndRemoveUntil(
                context, '/login', (_) => false),
          ),
        ]),
      );
}