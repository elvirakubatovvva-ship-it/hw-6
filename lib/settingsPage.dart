import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Настройки'),
        actions: [
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: ListView(
        children: [
          _buildProfileHeader(),
          const Divider(),
        
          _buildSettingsTile(Icons.notifications_none, 'Уведомления и звуки', Colors.red),
          _buildSettingsTile(Icons.lock_outline, 'Конфиденциальность', Colors.grey),
          _buildSettingsTile(Icons.pie_chart_outline, 'Данные и память', Colors.green),
          _buildSettingsTile(Icons.wb_sunny_outlined, 'Настройки чатов', Colors.cyan),
          _buildSettingsTile(Icons.devices, 'Устройства', Colors.orange),
          _buildSettingsTile(Icons.language, 'Язык', Colors.purple),
          
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Telegram для Android v10.0.1 (3845)',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return const ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      leading: CircleAvatar(
        radius: 30,
        child: Icon(Icons.person, size: 35),
      ),
      title: Text(
        'Кубатова Эльвира Мухтарбековна',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      subtitle: Text('+996 505 24 24 78'),
    );
  }
  Widget _buildSettingsTile(IconData icon, String title, Color iconColor) {
    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(title),
      onTap: () {},
    );
  }
}