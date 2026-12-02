import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import 'package:pr11/features/settings/settings_model.dart';
import 'package:pr11/features/users/users_model.dart';
import 'package:pr11/features/users/users_screen.dart';

import '../../fakes/fake_user_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  testWidgets('shows the offline view and Retry', (tester) async {
    final model = UsersModel(
      FakeUserRepository(fail: true, delay: const Duration(milliseconds: 300)),
    );

    final settings = SettingsModel(SharedPreferencesAsync(), false, null);

    addTearDown(model.dispose);
    addTearDown(settings.dispose);

    final initialLoad = model.load();

    await tester.pump(const Duration(milliseconds: 300));
    await initialLoad;

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: model),
          ChangeNotifierProvider.value(value: settings),
        ],
        child: const MaterialApp(home: UsersScreen()),
      ),
    );

    expect(find.text('No connection'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump();

    expect(find.text('No connection'), findsOneWidget);
  });
}
