import 'package:flutter/material.dart';

class UsersFilter extends StatelessWidget {
  const UsersFilter({super.key, required this.city, required this.onClear});

  final String city;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      leading: const Icon(Icons.location_city),
      title: Text('City: $city'),
      trailing: IconButton(
        tooltip: 'Clear filter',
        icon: const Icon(Icons.close),
        onPressed: onClear,
      ),
    );
  }
}
