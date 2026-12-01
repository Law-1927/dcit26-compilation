import 'package:flutter/material.dart';

void main() => runApp(const InputListApp());

class InputListApp extends StatelessWidget {
  const InputListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: const InputListScreen(),
    );
  }
}

class InputListScreen extends StatefulWidget {
  const InputListScreen({super.key});

  @override
  State<InputListScreen> createState() => _InputListScreenState();
}

class _InputListScreenState extends State<InputListScreen> {
  final _controller = TextEditingController();
  final _items = <String>[];

  void _addItem() {
    final value = _controller.text.trim();
    if (value.isEmpty) return;
    setState(() {
      _items.add(value);
      _controller.clear();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Items')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Enter Item',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addItem(),
                  ),
                ),
                const SizedBox(width: 12),
                FilledButton(onPressed: _addItem, child: const Text('ADD')),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _items.isEmpty
                  ? const Center(child: Text('No items yet'))
                  : ListView.separated(
                      itemCount: _items.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (context, index) => Card(
                        color: Colors.teal.shade50,
                        child: ListTile(
                          leading: CircleAvatar(child: Text('${index + 1}')),
                          title: Text(_items[index]),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
