import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'auth_model.dart';
import 'login_screen.dart';
import '../users/users_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthModel>();

    if (auth.signedIn) {
      return const UsersScreen();
    }

    return const LoginPage();
  }
}
