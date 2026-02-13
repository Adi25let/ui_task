import 'package:flutter/material.dart';

class ContactScreen extends StatefulWidget {

  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() =>_ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();


  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (
    _nameController.text.isEmpty ||
    _emailController.text.isEmpty ||
    _messageController.text.isEmpty
    ) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Заполните все поля'),
      backgroundColor: Colors.red),
      );
      return;
    }
    showDialog(context: context, builder: (context) => AlertDialog(
      title: const Text('Сообщение отправлено!'),
      content: Text('Спасибоб ${_nameController.text}!'),
      actions: [
        TextButton(onPressed: () {
          Navigator.pop(context);
          Navigator.pop(context);
        }, child: const Text('OK'),
        ),
      ],
    ),
    );
  }

  @override
  Widget build(BuildContext context) {
   return  SingleChildScrollView(
       padding: EdgeInsets.all(20),
       child: Column(
         children: [
           const ListTile(
             leading: Icon(Icons.email),
             title: Text('lodonadi5@gmail.com'),
           ),
           const SizedBox(height: 10),
           ListTile(
             leading: Icon(Icons.phone),
             title: Text('+996 774 86 82 89'),
           ),
           const SizedBox(height: 10),
           const ListTile(
             leading: Icon(Icons.location_on),
             title: Text('Кыргызстан, Бишкек'),
           ),
           const SizedBox(height: 30),
           const Text('Форма обратной связи',
           style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
           ),
           const SizedBox(height: 20),
           TextField(
             controller: _nameController,
             decoration: const InputDecoration(
               labelText: 'Ваше имя',
               border: OutlineInputBorder(),
             ),
           ),
           const SizedBox(height: 15),
           TextField(
             controller: _emailController,
             decoration: const InputDecoration(
               labelText: 'Ваша почта',
               border: OutlineInputBorder(),
             ),
             keyboardType: TextInputType.emailAddress,
           ),
           const SizedBox(height: 15),
           TextField(
             controller: _messageController,
             decoration: const InputDecoration(
               labelText: 'Соощение',
               border: OutlineInputBorder(),
             ),
             maxLines: 4,
           ),
           const SizedBox(height: 20),
           ElevatedButton(onPressed: _submitForm,
               child: const Text('Отправить сообщение'),
           ),
         ],
       ),
     );
  }


}
