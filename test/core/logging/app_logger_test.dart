import 'package:flutter_test/flutter_test.dart';

import 'package:environment/core/logging/app_logger.dart';

void main() {
  test('redacts sensitive metadata recursively', () {
    final sanitized = AppLogger.sanitizeMetadata({
      'token': 'access-token',
      'password': 'password-value',
      'path': '/login',
      'headers': <String, Object?>{
        'authorization': 'Bearer access-token',
      },
    });

    expect(sanitized['token'], '***');
    expect(sanitized['password'], '***');
    expect(sanitized['path'], '/login');
    expect(
      (sanitized['headers'] as Map<String, Object?>)['authorization'],
      '***',
    );
  });
}
