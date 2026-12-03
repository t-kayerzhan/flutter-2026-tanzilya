import '../../core/env.dart';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsModel extends ChangeNotifier {
  final SharedPreferencesAsync _prefs;

  bool _dark;
  String? _city;

  String? _developerHost;

  SettingsModel(this._prefs, this._dark, this._city, [this._developerHost]);

  String get apiHost => kDebugMode ? (_developerHost ?? Env.host) : Env.host;

  Future<void> setApiHost(String? value) async {
    if (!kDebugMode) return;

    _developerHost = value;

    if (value == null) {
      await _prefs.remove('developerHost');
    } else {
      await _prefs.setString('developerHost', value);
    }

    notifyListeners();
  }

  bool get dark => _dark;
  String? get city => _city;

  Future<void> setDark(bool value) async {
    _dark = value;
    notifyListeners();
    await _prefs.setBool('darkMode', value);
  }

  Future<void> setCity(String? value) async {
    _city = value;
    notifyListeners();

    if (value == null) {
      await _prefs.remove('cityFilter');
    } else {
      await _prefs.setString('cityFilter', value);
    }
  }
}
