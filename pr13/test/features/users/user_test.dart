import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:pr11/features/users/user.dart';

import '../../fixtures/user_fixture.dart';

void main() {
  test('Geo rejects a numeric latitude', () {
    final json = <String, dynamic>{'lat': -37.3159, 'lng': '81.1496'};

    expect(() => Geo.fromJson(json), throwsA(isA<TypeError>()));
  });

  group('User.fromJson', () {
    test('parses a valid user', () {
      final json = jsonDecode(userJson) as Map<String, dynamic>;

      final user = User.fromJson(json);

      expect(user.id, 1);
      expect(user.name, 'Leanne Graham');
      expect(user.address.city, 'Gwenborough');
      expect(user.address.geo.lat, -37.3159);
      expect(user.address.geo.lat, isA<double>());
    });

    test('throws TypeError when id is a String', () {
      final json = jsonDecode(userJson) as Map<String, dynamic>;
      json['id'] = '1';

      expect(() => User.fromJson(json), throwsA(isA<TypeError>()));
    });
  });
}
