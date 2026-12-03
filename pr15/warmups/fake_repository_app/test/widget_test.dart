import 'package:flutter_test/flutter_test.dart';

import 'package:fake_repository_app/models/items_model.dart';
import 'package:fake_repository_app/repositories/fake_item_repository.dart';

void main() {
  test('Fake repository supports data, error and empty states', () async {
    final repository = FakeItemRepository();
    final model = ItemsModel(repository);
    addTearDown(model.dispose);

    await model.load();
    expect(model.state, LoadState.data);
    expect(model.items, hasLength(3));

    repository.mode = DemoMode.error;
    await model.load();
    expect(model.state, LoadState.error);

    repository.mode = DemoMode.empty;
    await model.load();
    expect(model.state, LoadState.empty);
  });
}
