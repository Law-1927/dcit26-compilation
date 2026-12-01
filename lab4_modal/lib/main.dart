import 'package:flutter/material.dart';

import 'widgets/sample_modal.dart';

void main() => runApp(const ModalApp());

class ModalApp extends StatelessWidget {
  const ModalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.deepPurple),
      home: const ModalHome(),
    );
  }
}

class ModalHome extends StatelessWidget {
  const ModalHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Modal and Scrolling')),
      body: Center(
        child: FilledButton(
          onPressed: () => showDialog<void>(
            context: context,
            builder: (_) => const SampleModal(),
          ),
          child: const Text('OPEN MODAL'),
        ),
      ),
    );
  }
}
