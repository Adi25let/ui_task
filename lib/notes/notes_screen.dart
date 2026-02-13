import 'package:flutter/material.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

@override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final List<Map<String, dynamic>> notes = [
    {
      'title': 'buy something',
      'description': 'buy something from the store',
      'color': Colors.orange[100],
      'icon': Icons.shopping_cart,
    },
    {
      'title': 'buy something',
      'description': 'ListView, Card, StatefullWidget',
      'color': Colors.blue[100],
      'icon': Icons.code,
    },
    {
      'title': 'Remember something',
      'description': 'Call to my mom',
      'color': Colors.green[100],
      'icon': Icons.phone,
    },
    {
      'title': 'buy something',
      'description': 'buy something from the store',
      'color': Colors.red[100],
      'icon': Icons.fitness_center,
    },
  ];


  bool _isDarkTheme = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Zametki'),
        actions: [
          Switch(
          value: _isDarkTheme,
          onChanged: (value) {
          setState(() {
            _isDarkTheme = value;
          });
          },
          ),
        ],
      ),
      body: _buildBody(),
      floatingActionButton: FloatingActionButton(
          onPressed: _addNote,
      child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildBody() {
    return ListView.builder(
      itemCount: notes.length,
      itemBuilder: (context, index) {
        return _buildNoteCard(index);
      },
    );
  }

  Widget _buildNoteCard(int index) {
    final note = notes[index];

    return Card(
      margin: const EdgeInsets.all(8),
      elevation: 4,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: note['color'],
          child: Icon(note['icon'], color: Colors.black87),
        ),
        title: Text(
          note['title'],
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(note
        ['description']),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () => _deleteNote(index),
        ),
        onTap: () => _editNote(index),
        contentPadding: const EdgeInsets.all(12),
      ),
    );
  }

  void _addNote() {
    print('Добавить новую заметку');
  }

  void _editNote(int index) {
    print('Редактировать заметку: ${notes[index]['title']}');
  }

  void _deleteNote(int index) {
    setState(() {
      notes.removeAt(index);
    });
  }

}