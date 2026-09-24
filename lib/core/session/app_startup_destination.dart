enum AppStartupDestination { onboarding, login, home }

class AppStartupDestinationResolver {
  const AppStartupDestinationResolver._();

  static AppStartupDestination resolve({
    required bool hasValidSession,
    required bool isOnboardingCompleted,
  }) {
    if (hasValidSession) return AppStartupDestination.home;
    return isOnboardingCompleted
        ? AppStartupDestination.login
        : AppStartupDestination.onboarding;
  }
}
