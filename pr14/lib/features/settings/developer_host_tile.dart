import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'settings_model.dart';
import '../users/users_model.dart';

class DeveloperHostTile extends StatelessWidget {
  const DeveloperHostTile({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsModel>();

    return ListTile(
      leading: const Icon(Icons.developer_mode),
      title: const Text('Developer: API host'),
      subtitle: Text(settings.apiHost),
      onTap: () async {
        final selected = await showDialog<String>(
          context: context,
          builder: (context) => SimpleDialog(
            title: const Text('Select API host'),
            children: [
              SimpleDialogOption(
                onPressed: () => Navigator.pop(context, 'default'),
                child: const Text('Default environment'),
              ),
              SimpleDialogOption(
                onPressed: () =>
                    Navigator.pop(context, 'jsonplaceholder.typicode.com'),
                child: const Text('JSONPlaceholder'),
              ),
              SimpleDialogOption(
                onPressed: () => Navigator.pop(context, 'example.invalid'),
                child: const Text('Offline test'),
              ),
            ],
          ),
        );

        if (!context.mounted || selected == null) return;

        final users = context.read<UsersModel>();

        await settings.setApiHost(selected == 'default' ? null : selected);

        if (!context.mounted) return;

        await users.load();
      },
    );
  }
}
