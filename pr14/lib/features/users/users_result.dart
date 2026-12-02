import 'user.dart';

class UsersResult {
  final List<User> items;
  final bool fromCache;

  const UsersResult({required this.items, required this.fromCache});
}
