import '../../../core/api/api_exception.dart';
import '../user.dart';
import '../user_repository.dart';

class FakeUserRepository implements UserRepository {
  FakeUserRepository({this.fail = false, this.delay = Duration.zero});

  final bool fail;
  final Duration delay;

  final List<User> _users = [
    _makeUser(1, 'Alice Smith', 'Almaty'),
    _makeUser(2, 'Bob Johnson', 'Astana'),
  ];

  static User _makeUser(int id, String name, String city) {
    return User(
      id: id,
      name: name,
      username: 'user$id',
      email: 'user$id@example.com',
      phone: '123456789',
      website: null,
      address: Address(
        street: 'Main Street',
        suite: '1',
        city: city,
        zipcode: '050000',
        geo: const Geo(lat: 43.2, lng: 76.9),
      ),
      company: (name: 'Demo Company', catchPhrase: 'Demo user', bs: 'demo'),
    );
  }

  Future<void> _prepare() async {
    if (delay != Duration.zero) {
      await Future<void>.delayed(delay);
    }

    if (fail) {
      throw const NoConnectionException();
    }
  }

  @override
  Future<UsersResult> getAll() async {
    await _prepare();

    return UsersResult(items: List.unmodifiable(_users), fromCache: false);
  }

  @override
  Future<User> getById(int id) async {
    await _prepare();

    for (final user in _users) {
      if (user.id == id) {
        return user;
      }
    }

    throw const NotFoundException();
  }

  @override
  Future<User> create(User draft) async {
    await _prepare();

    _users.add(draft);
    return draft;
  }

  @override
  void close() {}
}
