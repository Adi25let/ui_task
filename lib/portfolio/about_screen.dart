import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: CircleAvatar(
              radius: 60,
              backgroundColor: Colors.blue,
              child: Icon(Icons.person, size: 70, color: Colors.white),
            ),
          ),
          const SizedBox(height: 20),
          const Text('Имя: Адилет',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text('Профессия: Flutter-разработчик',
          style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(padding: const EdgeInsets.all(15),
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Навыки',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    Chip(label: const Text('Flutter')),
                    Chip(label: const Text('Dart')),
                    Chip(label: const Text('Firebase')),
                    Chip(label: const Text('Git')),
                    Chip(label: const Text('UI/UX')),
                  ],
                ),
              ],
            ),
            ),
          ),
        ],
      ),
      );

  }
}