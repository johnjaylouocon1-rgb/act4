import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple List Cycle Demo',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const ListCyclePage(),
    );
  }
}

class ListCyclePage extends StatefulWidget {
  const ListCyclePage({super.key});

  @override
  State<ListCyclePage> createState() => _ListCyclePageState();
}

class _ListCyclePageState extends State<ListCyclePage> {
  final List<String> _items = ['Apple', 'Banana', 'Cherry', 'Date', 'Elderberry'];
  int _index = 0;

  void _next() => setState(() => _index = (_index + 1) % _items.length);
  void _prev() => setState(() => _index = (_index - 1 + _items.length) % _items.length);

  String _makeFancy(String text) => '🍎 ${text.toUpperCase()} 🍌';

  @override
  Widget build(BuildContext context) {
    final current = _items[_index];
    return Scaffold(
      appBar: AppBar(title: const Text('List Cycle Demo')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CycleCard(
              item: current,
              onNext: _next,
              onPrev: _prev,
              transformer: _makeFancy,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: _items.map((item) {
                  return ListTile(
                    title: Text(item),
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Tapped: ${_makeFancy(item)}')),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CycleCard extends StatelessWidget {
  final String item;
  final VoidCallback onNext;
  final VoidCallback onPrev;
  final String Function(String) transformer;

  const CycleCard({
    super.key,
    required this.item,
    required this.onNext,
    required this.onPrev,
    required this.transformer,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(transformer(item), style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(onPressed: onPrev, icon: const Icon(Icons.chevron_left)),
                IconButton(onPressed: onNext, icon: const Icon(Icons.chevron_right)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
