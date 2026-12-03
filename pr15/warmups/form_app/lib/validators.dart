String? validateEmail(String? value) {
  final email = value?.trim() ?? '';

  if (email.isEmpty) {
    return 'Enter an email';
  }

  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
    return 'Enter a valid email';
  }

  return null;
}

String? validatePassword(String? value) {
  if (value == null || value.length < 8) {
    return 'Minimum 8 characters';
  }

  return null;
}
