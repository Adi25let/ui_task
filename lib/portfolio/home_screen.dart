import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ui_task/portfolio/project_screen.dart';
import 'package:ui_task/portfolio/settings_screen.dart';

import 'about_screen.dart';
import 'contact_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
int _selectedIndex = 0;

final List<Widget> _screens = [
  const Center(child: Text('Добро пожаловать')),
  const AboutScreen(),
  const ProjectScreen(),
  const ContactScreen(),
  const SettingsScreen(),
];

void _onItemTapped(int index) {
  setState(() {
    _selectedIndex = index;
  });
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Портфолио')),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.blue,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Главная'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Обо мне'),
            BottomNavigationBarItem(icon: Icon(Icons.work), label: 'Проекты'),
            BottomNavigationBarItem(icon: Icon(Icons.contact_mail), label: 'Контакты'),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Настройки'),
          ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}