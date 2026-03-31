import 'package:flutter/material.dart';

class CallPage extends StatelessWidget {
  const CallPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> calls = [
      {'name': 'Мама', 'date': 'Сегодня, 14:20', 'isReceived': true, 'letter': 'М'},
      {'name': 'Камил байке', 'date': 'Вчера, 18:45', 'isReceived': false, 'letter': 'К'},
      {'name': 'Акак', 'date': '20 мая, 10:00', 'isReceived': true, 'letter': 'А'},
      {'name': 'Медина', 'date': '19 мая, 21:15', 'isReceived': false, 'letter': 'М'},
      {'name': 'Элина', 'date': '15 мая, 12:30', 'isReceived': true, 'letter': 'Э'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Звонки'),
        actions: const [
          Icon(Icons.search),
          SizedBox(width: 16),
          Icon(Icons.more_vert),
          SizedBox(width: 16),
        ],
      ),
      body: ListView.separated(
        itemCount: calls.length,
        separatorBuilder: (context, index) => const Divider(indent: 70, height: 1),
        itemBuilder: (context, index) {
          final call = calls[index];
          return ListTile(
            leading: CircleAvatar(
              radius: 25,
              backgroundColor: Colors.blue.shade300,
              child: Text(
                call['letter'],
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
            title: Text(
              call['name'],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Row(
              children: [
                Icon(
                  call['isReceived'] ? Icons.call_received : Icons.call_made,
                  size: 14,
                  color: call['isReceived'] ? Colors.red : Colors.green,
                ),
                const SizedBox(width: 5),
                Text(call['date']),
              ],
            ),
            trailing: const Icon(
              Icons.call,
              color: Color(0xFF2AABEE),
            ),
            onTap: () {
        
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF2AABEE),
        child: const Icon(Icons.add_ic_call, color: Colors.white),
      ),
    );
  }
}