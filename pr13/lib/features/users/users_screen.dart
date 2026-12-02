import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../settings/settings_model.dart';
import 'users_model.dart';
import 'widgets/offline_banner.dart';
import 'widgets/user_tile.dart';
import 'widgets/users_empty_view.dart';
import 'widgets/users_error_view.dart';
import 'widgets/users_filter.dart';
import 'widgets/users_header.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<UsersModel>();
    final settings = context.watch<SettingsModel>();

    if (model.loading && model.items.isEmpty) {
      return const Scaffold(
        appBar: UsersHeader(),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (model.error != null && model.items.isEmpty) {
      return Scaffold(
        appBar: const UsersHeader(),
        body: UsersErrorView(error: model.error, onRetry: model.load),
      );
    }

    final filteredUsers = settings.city == null
        ? model.items
        : model.items
              .where((user) => user.address.city == settings.city)
              .toList();

    return Scaffold(
      appBar: const UsersHeader(),
      body: Column(
        children: [
          if (model.fromCache) OfflineBanner(onRetry: model.load),
          if (settings.city != null)
            UsersFilter(
              city: settings.city!,
              onClear: () => settings.setCity(null),
            ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: model.load,
              child: filteredUsers.isEmpty
                  ? const UsersEmptyView()
                  : ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount: filteredUsers.length,
                      separatorBuilder: (_, _) => const Divider(height: 1),
                      itemBuilder: (context, index) =>
                          UserTile(user: filteredUsers[index]),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
