import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:pr11/core/api/api_client.dart';
import 'package:pr11/core/api/api_exception.dart';
import 'package:pr11/core/storage/secure_store.dart';
import 'package:pr11/features/users/user_repository.dart';

import '../../fixtures/user_fixture.dart';

class TestSecureStore extends SecureStore {
  @override
  Future<String?> readToken() async => null;
}

void main() {
  test('numeric latitude maps to BadResponseException', () async {
    final json = jsonDecode(userJson) as Map<String, dynamic>;
    json['address']['geo']['lat'] = -37.3159;

    final client = MockClient((request) async {
      return http.Response(jsonEncode([json]), 200);
    });

    final repository = HttpUserRepository(ApiClient(client, TestSecureStore()));

    addTearDown(repository.close);

    await expectLater(
      repository.getAll(),
      throwsA(
        isA<BadResponseException>().having(
          (error) => error.detail,
          'detail',
          'users: lat is not a String',
        ),
      ),
    );
  });

  group('HttpUserRepository', () {
    test('404 maps to NotFoundException', () async {
      final client = MockClient((request) async {
        return http.Response('{"error":"gone"}', 404);
      });

      final repository = HttpUserRepository(
        ApiClient(client, TestSecureStore()),
      );

      addTearDown(repository.close);

      await expectLater(
        repository.getById(99),
        throwsA(isA<NotFoundException>()),
      );
    });

    test('500 maps to ServerException', () async {
      final client = MockClient((request) async {
        return http.Response('{"error":"server"}', 500);
      });

      final repository = HttpUserRepository(
        ApiClient(client, TestSecureStore()),
      );

      addTearDown(repository.close);

      await expectLater(
        repository.getById(99),
        throwsA(isA<ServerException>()),
      );
    });

    test('SocketException maps to NoConnectionException', () async {
      final client = MockClient((request) async {
        throw const SocketException('down');
      });

      final repository = HttpUserRepository(
        ApiClient(client, TestSecureStore()),
      );

      addTearDown(repository.close);

      await expectLater(
        repository.getById(99),
        throwsA(isA<NoConnectionException>()),
      );
    });
  });
}
