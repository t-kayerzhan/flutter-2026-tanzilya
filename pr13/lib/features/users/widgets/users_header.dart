import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../settings/settings_screen.dart';
import '../new_user_screen.dart';
import '../users_model.dart';

class UsersHeader extends StatelessWidget implements PreferredSizeWidget {
  const UsersHeader({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('Users — Practice 13'),
      actions: [
        IconButton(
          tooltip: 'Settings',
          icon: const Icon(Icons.settings),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
            );
          },
        ),
        IconButton(
          tooltip: 'Reload',
          onPressed: () => context.read<UsersModel>().load(),
          icon: const Icon(Icons.refresh),
        ),
        IconButton(
          tooltip: 'New user',
          icon: const Icon(Icons.person_add),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const NewUserScreen()),
            );
          },
        ),
      ],
    );
  }
}
