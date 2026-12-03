import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/items_model.dart';
import 'repositories/fake_item_repository.dart';

void main() {
  final repository = FakeItemRepository();

  runApp(
    MultiProvider(
      providers: [
        Provider<FakeItemRepository>.value(value: repository),
        ChangeNotifierProvider(create: (_) => ItemsModel(repository)..load()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ItemsScreen(),
    );
  }
}

class ItemsScreen extends StatelessWidget {
  const ItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ItemsModel>();
    final repository = context.read<FakeItemRepository>();

    return Scaffold(
      appBar: AppBar(title: const Text('Fake Repository')),
      body: Column(
        children: [
          Wrap(
            spacing: 8,
            children: DemoMode.values.map((mode) {
              return OutlinedButton(
                onPressed: model.state == LoadState.loading
                    ? null
                    : () {
                        repository.mode = mode;
                        model.load();
                      },
                child: Text(mode.name),
              );
            }).toList(),
          ),
          Expanded(
            child: switch (model.state) {
              LoadState.loading => const Center(
                child: CircularProgressIndicator(),
              ),
              LoadState.error => Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('No connection'),
                    FilledButton(
                      onPressed: model.load,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
              LoadState.empty => const Center(child: Text('No items found')),
              LoadState.data => ListView.builder(
                itemCount: model.items.length,
                itemBuilder: (_, index) {
                  return ListTile(title: Text(model.items[index]));
                },
              ),
            },
          ),
        ],
      ),
    );
  }
}
