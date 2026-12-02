import 'package:flutter/material.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Още')),
      body: ListView(
        children: const [
          ListTile(leading: Icon(Icons.account_balance_wallet), title: Text('Наличности / Кеш')),
          ListTile(leading: Icon(Icons.credit_card), title: Text('Задължения и вноски')),
          ListTile(leading: Icon(Icons.attach_money), title: Text('Приходи')),
          ListTile(leading: Icon(Icons.category), title: Text('Категории')),
          ListTile(leading: Icon(Icons.backup), title: Text('Backup / Експорт')),
          ListTile(leading: Icon(Icons.settings), title: Text('Настройки')),
        ],
      ),
    );
  }
}
