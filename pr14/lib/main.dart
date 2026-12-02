import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/api/api_client.dart';
import 'core/storage/secure_store.dart';

import 'features/auth/auth_model.dart';
import 'app.dart';
import 'features/settings/settings_model.dart';
import 'features/users/user_repository.dart';
import 'features/users/demo/fake_user_repository.dart';
import 'features/users/users_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Level 2: Load settings before runApp.
  final prefs = SharedPreferencesAsync();

  final dark = await prefs.getBool('darkMode') ?? false;

  final city = await prefs.getString('cityFilter');

  // Level 3: Restore the login token.
  final store = SecureStore();
  final token = await store.readToken();

  // Practice 11: API and repository.
  final api = ApiClient.create(store);
  final demoMode = const String.fromEnvironment('DEMO_MODE') == 'true';

  final UserRepository repository = demoMode
      ? FakeUserRepository()
      : HttpUserRepository(api);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SettingsModel(prefs, dark, city)),
        ChangeNotifierProvider(create: (_) => AuthModel(store, token)),
        ChangeNotifierProvider(create: (_) => UsersModel(repository)..load()),
      ],
      child: const App(),
    ),
  );
}
