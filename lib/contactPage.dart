import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
   
    final List<Map<String, String>> contacts = [
      {'name': 'Папа', 'letter': 'П'},
      {'name': 'Мама', 'letter': 'М'},
      {'name': 'Камил байке', 'letter': 'К'},
      {'name': 'Медина', 'letter': 'М'},
      {'name': 'Акак', 'letter': 'А'},
      {'name': 'Элина', 'letter': 'Э'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Контакты'),
        actions: const [
          Icon(Icons.search),
          SizedBox(width: 16),
          Icon(Icons.sort),
          SizedBox(width: 16),
        ],
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue.shade300,
              child: Text(
                contacts[index]['letter']!,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            title: Text(
              contacts[index]['name']!,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            subtitle: const Text(
              'в сети',
              style: TextStyle(color: Colors.blue), 
            ),
            onTap: () {
             
            },
          );
        },
      ),
    );
  }
}