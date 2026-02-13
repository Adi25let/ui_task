import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
bool _notifications = true;
bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return ListView(
        children: [
          SwitchListTile(
            title: const Text('Уведомления'),
            secondary: const Icon(Icons.notifications),
            value: _notifications,
              onChanged: (value) {
            setState(() {
              _notifications = value;
            });
              },
          ),
          SwitchListTile(
            title: const Text('Темная тема'),
            secondary: const Icon(Icons.dark_mode),
            value: _darkMode,
              onChanged: (value) {
            setState(() {
              _darkMode = value;
            });
              },
          ),
        ],
    );
  }
}