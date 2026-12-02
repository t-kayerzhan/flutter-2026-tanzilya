import 'package:http/http.dart' as http;

import '../../core/api/api_client.dart';
import '../../core/api/api_exception.dart';

import 'user.dart';
import 'users_cache.dart';
import 'users_result.dart';

export 'users_result.dart';

abstract interface class UserRepository {
  Future<UsersResult> getAll();
  Future<User> getById(int id);
  Future<User> create(User draft);
  void close();
}

class HttpUserRepository implements UserRepository {
  HttpUserRepository(this._api, [UsersCache? cache])
    : _cache = cache ?? UsersCache();

  final ApiClient _api;
  final UsersCache _cache;

  T _parse<T>(Object? Function() parse, String endpoint) {
    try {
      return parse() as T;
    } on ApiException {
      rethrow;
    } on TypeError catch (e) {
      throw BadResponseException('$endpoint: $e');
    } on FormatException catch (e) {
      throw BadResponseException('$endpoint: $e');
    } on ArgumentError catch (e) {
      throw BadResponseException('$endpoint: $e');
    }
  }

  Map<String, dynamic> _object(http.Response response, String endpoint) {
    return _parse<Map<String, dynamic>>(
      () => _api.decodeResponse(response) as Map<String, dynamic>,
      endpoint,
    );
  }

  Future<List<User>> _fetch() async {
    final response = await _api.get('/users');

    return _parse<List<User>>(() {
      final raw = _api.decodeResponse(response) as List<dynamic>;

      return raw.map((item) {
        final json = item as Map<String, dynamic>;
        final address = json['address'];
        if (address is Map<String, dynamic>) {
          final geo = address['geo'];
          if (geo is Map<String, dynamic> && geo['lat'] is! String) {
            throw const BadResponseException('users: lat is not a String');
          }
        }
        return User.fromJson(json);
      }).toList();
    }, 'users');
  }

  @override
  @override
  Future<UsersResult> getAll() async {
    try {
      final fresh = await _fetch();

      await _cache.save(fresh);

      return UsersResult(items: fresh, fromCache: false);
    } on NoConnectionException {
      final saved = await _cache.load();

      if (saved == null) {
        rethrow;
      }

      return UsersResult(items: saved, fromCache: true);
    }
  }

  @override
  @override
  Future<User> getById(int id) async {
    final response = await _api.get('/users/$id');

    return _parse<User>(
      () => User.fromJson(_object(response, 'users/$id')),
      'users/$id',
    );
  }

  @override
  @override
  Future<User> create(User draft) async {
    final body = draft.toJson()..remove('id');

    final response = await _api.post('/users', body);

    if (response.statusCode != 201) {
      throw BadResponseException(
        'POST users: expected 201, '
        'got ${response.statusCode}',
      );
    }

    return _parse<User>(
      () => User.fromJson(_object(response, 'POST users')),
      'POST users',
    );
  }

  @override
  @override
  void close() {
    _api.close();
  }
}
