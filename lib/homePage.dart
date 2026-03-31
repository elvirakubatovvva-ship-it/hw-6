import 'package:flutter/material.dart';
import 'appDrawer.dart'; 

class HomePage extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const HomePage({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Telegram'),
        actions: const [
          Icon(Icons.search),
          SizedBox(width: 16),
        ],
      ),
      drawer: AppDrawer(
        onToggleTheme: widget.onToggleTheme,
        themeMode: widget.themeMode,
      ),
      
      body: _currentIndex == 0 ? _buildChatList() : _buildPlaceholder(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Чаты'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Личные'),
          BottomNavigationBarItem(icon: Icon(Icons.campaign_outlined), label: 'Каналы'),
        ],
      ),
      
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF2AABEE),
        child: const Icon(Icons.edit, color: Colors.white),
      ),
    );
  }

  Widget _buildChatList() {
    final List<Map<String, String>> chats = [
      {'name': 'Мама', 'msg': 'Привет! Как дела?', 'time': '12:30', 'letter': 'М'},
      {'name': 'Geeks 04-Flutter07022026', 'msg': 'Урок №6 опубликован', 'time': 'Вчера', 'letter': 'G'},
      {'name': 'Акак', 'msg': 'Спасибо!', 'time': 'Вчера', 'letter': 'А'},
    ];

    return ListView.separated(
      itemCount: chats.length,
      separatorBuilder: (context, index) => const Divider(height: 1, indent: 70),
      itemBuilder: (context, index) {
        return ListTile(
          leading: CircleAvatar(
            radius: 25,
            backgroundColor: Colors.blue.shade400,
            child: Text(
              chats[index]['letter']!,
              style: const TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
          title: Text(
            chats[index]['name']!,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            chats[index]['msg']!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          trailing: Text(
            chats[index]['time']!,
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
          onTap: () {},
        );
      },
    );
  }
  Widget _buildPlaceholder() {
    return const Center(
      child: Text('....', style: TextStyle(fontSize: 18)),
    );
  }
}