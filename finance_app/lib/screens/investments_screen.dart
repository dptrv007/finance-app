import 'package:flutter/material.dart';

class InvestmentsScreen extends StatelessWidget {
  const InvestmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Инвестиции')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _section('Метали', [
            _assetTile('Сребро', '0 oz', '0.00 лв'),
            _assetTile('Злато', '0 oz', '0.00 лв'),
          ]),
          const SizedBox(height: 16),
          _section('Крипто', [
            _assetTile('Няма добавени', '', ''),
          ]),
          const SizedBox(height: 16),
          _section('Акции / ETF', [
            _assetTile('Няма добавени', '', ''),
          ]),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _section(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        ...children,
      ],
    );
  }

  Widget _assetTile(String name, String qty, String value) {
    return Card(
      color: const Color(0xFF1E1E1E),
      child: ListTile(
        title: Text(name),
        subtitle: qty.isNotEmpty ? Text(qty) : null,
        trailing: value.isNotEmpty ? Text(value, style: const TextStyle(fontWeight: FontWeight.bold)) : null,
      ),
    );
  }
}
