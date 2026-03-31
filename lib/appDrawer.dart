import 'package:flutter/material.dart';
import 'callPage.dart';
import 'contactPage.dart';
import 'settingsPage.dart';

class AppDrawer extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const AppDrawer({super.key, required this.onToggleTheme, required this.themeMode});

  @override
  Widget build(BuildContext context) {
    final isDark = themeMode == ThemeMode.dark;

    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(color: isDark ? Colors.blueGrey.shade900 : const Color(0xFF2AABEE)),
            accountName: const Text('Кубатова Эльвира Мухтарбековна', style: TextStyle(fontWeight: FontWeight.bold)),
            accountEmail: const Text('+996 505 24 24 78'),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 40, color: Color(0xFF2AABEE)),
            ),
            otherAccountsPictures: [
              IconButton(
                icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode, color: Colors.white),
                onPressed: onToggleTheme,
              ),
            ],
          ),
          _item(context, Icons.call_outlined, 'Звонки', const CallPage()),
          _item(context, Icons.person_outline, 'Контакты', const ContactPage()),
          const Divider(),
          _item(context, Icons.settings_outlined, 'Настройки', const SettingsPage()),
        ],
      ),
    );
  }

  Widget _item(BuildContext context, IconData icon, String title, Widget page) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
    );
  }
}