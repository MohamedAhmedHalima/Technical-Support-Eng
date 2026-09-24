import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:environment/core/storage/cache_helper.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    CacheHelper.isOnboardingCompleted = false;
    CacheHelper.isDark = false;
    CacheHelper.isRememberMe = false;
  });

  test('onboarding completion is saved and restored', () async {
    await CacheHelper.setOnboardingCompleted(true);
    CacheHelper.isOnboardingCompleted = false;

    await CacheHelper.getOnboardingCompleted();

    expect(CacheHelper.isOnboardingCompleted, isTrue);
  });

  test('theme preference is independent from remember-me preference', () async {
    await CacheHelper.setThem(true);
    await CacheHelper.setIsRememberMe(false);
    CacheHelper.isDark = false;
    CacheHelper.isRememberMe = true;

    await CacheHelper.getThem();
    await CacheHelper.getIsRememberMe();

    expect(CacheHelper.isDark, isTrue);
    expect(CacheHelper.isRememberMe, isFalse);
  });
}
