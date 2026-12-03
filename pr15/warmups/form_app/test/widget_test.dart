import 'package:flutter_test/flutter_test.dart';

import 'package:form_app/validators.dart';

void main() {
  test('Email validation', () {
    expect(validateEmail('hello'), isNotNull);
    expect(validateEmail('test@example.com'), isNull);
  });

  test('Password validation', () {
    expect(validatePassword('123'), isNotNull);
    expect(validatePassword('12345678'), isNull);
  });
}
