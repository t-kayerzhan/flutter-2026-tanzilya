import 'package:flutter/material.dart';

import 'settings_model.dart';

class CityFilterField extends StatelessWidget {
  const CityFilterField({
    super.key,
    required this.settings,
    required this.cities,
  });

  final SettingsModel settings;
  final List<String> cities;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: DropdownButtonFormField<String>(
        key: ValueKey(settings.city),
        initialValue: cities.contains(settings.city) ? settings.city : null,
        decoration: const InputDecoration(
          labelText: 'City filter',
          border: OutlineInputBorder(),
        ),
        items: [
          const DropdownMenuItem<String>(
            value: null,
            child: Text('All cities'),
          ),
          for (final city in cities)
            DropdownMenuItem<String>(value: city, child: Text(city)),
        ],
        onChanged: (value) {
          settings.setCity(value);
        },
      ),
    );
  }
}
