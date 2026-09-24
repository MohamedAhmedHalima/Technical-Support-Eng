import 'package:flutter_test/flutter_test.dart';

import 'package:environment/app/routing/routes.dart';
import 'package:environment/core/config/app_config.dart';
import 'package:environment/core/session/auth_route_guard.dart';
import 'package:environment/core/storage/cache_helper.dart';

void main() {
  const guard = AuthRouteGuard();

  setUp(() {
    CacheHelper.accessToken = null;
  });

  test('allows public routes without a session', () {
    expect(guard.canAccess(Routes.loginUi), isTrue);
    expect(guard.canAccess(Routes.otpPage), isTrue);
    expect(guard.canAccess(Routes.onboarding), isTrue);
  });

  test('uses the development bypass setting for protected routes', () {
    expect(
      guard.canAccess(Routes.settingPage),
      AppConfig.bypassAuthForDevelopment,
    );
  });

  test('allows protected routes with a session', () {
    CacheHelper.accessToken = 'test-token';

    expect(guard.canAccess(Routes.settingPage), isTrue);
  });
}
