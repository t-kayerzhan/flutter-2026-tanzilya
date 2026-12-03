import 'package:flutter/foundation.dart';

import '../repositories/item_repository.dart';

enum LoadState { loading, error, empty, data }

class ItemsModel extends ChangeNotifier {
  ItemsModel(this._repository);

  final ItemRepository _repository;

  LoadState state = LoadState.empty;
  List<String> items = [];

  Future<void> load() async {
    if (state == LoadState.loading) return;

    state = LoadState.loading;
    notifyListeners();

    try {
      items = await _repository.getItems();

      state = items.isEmpty ? LoadState.empty : LoadState.data;
    } catch (_) {
      items = [];
      state = LoadState.error;
    }

    notifyListeners();
  }
}
