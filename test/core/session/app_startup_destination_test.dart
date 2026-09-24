import 'package:flutter_test/flutter_test.dart';

import 'package:environment/core/session/app_startup_destination.dart';

void main() {
  test('first launch opens onboarding', () {
    expect(
      AppStartupDestinationResolver.resolve(
        hasValidSession: false,
        isOnboardingCompleted: false,
      ),
      AppStartupDestination.onboarding,
    );
  });

  test('completed onboarding without session opens login', () {
    expect(
      AppStartupDestinationResolver.resolve(
        hasValidSession: false,
        isOnboardingCompleted: true,
      ),
      AppStartupDestination.login,
    );
  });

  test('valid session opens home', () {
    expect(
      AppStartupDestinationResolver.resolve(
        hasValidSession: true,
        isOnboardingCompleted: true,
      ),
      AppStartupDestination.home,
    );
  });
}
