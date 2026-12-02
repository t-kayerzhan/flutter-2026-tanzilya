import 'package:flutter/material.dart';

import '../../../core/api/api_exception.dart';
import 'users_message.dart';

class UsersErrorView extends StatelessWidget {
  const UsersErrorView({super.key, required this.error, required this.onRetry});

  final ApiException? error;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return switch (error) {
      NoConnectionException() => UsersMessage(
        title: 'No connection',
        subtitle: 'No internet connection and no saved users.',
        onRetry: onRetry,
      ),
      NotFoundException() => const UsersMessage(
        title: 'Not found',
        subtitle: 'The requested resource was not found.',
      ),
      UnauthorizedException() => const UsersMessage(
        title: 'Unauthorized',
        subtitle: 'Access to this resource is denied.',
      ),
      ServerException(:final status) => UsersMessage(
        title: 'Server error $status',
        subtitle: 'The server could not complete the request.',
        onRetry: onRetry,
      ),
      BadResponseException() => const UsersMessage(
        title: 'Bad response',
        subtitle: 'The server returned unexpected data.',
      ),
      _ => UsersMessage(
        title: 'Error',
        subtitle: 'Could not load users.',
        onRetry: onRetry,
      ),
    };
  }
}
