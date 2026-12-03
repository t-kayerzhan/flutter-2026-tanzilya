import 'item_repository.dart';

enum DemoMode { data, error, empty }

class FakeItemRepository implements ItemRepository {
  DemoMode mode = DemoMode.data;

  @override
  Future<List<String>> getItems() async {
    await Future<void>.delayed(const Duration(seconds: 1));

    return switch (mode) {
      DemoMode.data => ['Alice', 'Bob', 'Charlie'],
      DemoMode.empty => [],
      DemoMode.error => throw Exception('No connection'),
    };
  }
}
