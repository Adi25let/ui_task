import 'package:flutter/material.dart';
import 'package:ui_task/portfolio/project_detail_screen.dart';

class ProjectScreen extends StatelessWidget{
  const ProjectScreen({super.key});

  final List<Map<String, dynamic>> projects = const [{

    'id': 1,
    'title': 'Калькулятор',
    'description': 'Простой калькулятор на Flutter',
    'tech': 'Flutter, Dart',
    'icon': Icons.calculate,
  },
    {
      'id': 2,
      'title': 'Погодное приложение',
      'description': 'Приложение для отображения погоды',
      'tech': 'Flutter, API',
      'icon': Icons.cloud,
    },
    {
      'id': 3,
      'title': 'Список задач',
      'description': 'To-Do приложение с локальным хранением',
      'tech': 'Flutter, SQLite',
      'icon': Icons.checklist,
  }];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
          itemCount: projects.length,
          itemBuilder: (context, index) {
            final project = projects[index];
            return Card(
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: Icon(project['icon'] as IconData, color: Colors.blue),
                title: Text(project['title'] as String),
                subtitle: Text(project['description'] as String),
                  trailing: const Icon(Icons.arrow_forward),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ProjectDetailScreen(project: project),
                  ),
                  );
                },
              ),
            );
          }
    );
  }
}