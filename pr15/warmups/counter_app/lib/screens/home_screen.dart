import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/counter_model.dart';
import 'second_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.watch<CounterModel>().count;

    return Scaffold(
      appBar: AppBar(title: const Text('Counter App')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Shared counter'),
            Text('$count', style: const TextStyle(fontSize: 48)),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () {
                context.read<CounterModel>().increment();
              },
              child: const Text('Increment'),
            ),
            OutlinedButton(
              onPressed: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => const SecondScreen()));
              },
              child: const Text('Second screen'),
            ),
          ],
        ),
      ),
    );
  }
}
