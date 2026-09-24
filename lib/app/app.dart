import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:environment/app/di/multi_bloc_provider_list.dart';
import 'package:environment/app/di/service_locator.dart';
import 'package:environment/app/routing/app_routes.dart';
import 'package:environment/app/routing/routes.dart';
import 'package:environment/core/session/session_expiry_notifier.dart';
import 'package:environment/core/storage/cache_helper.dart';
import 'package:environment/core/theme/theme.dart';
import 'package:environment/features/auth/login/logic/auth_state_bloc/auth_status_bloc.dart';

class MyApp extends StatefulWidget {
  final AppRouter appRouter;

  const MyApp({super.key, required this.appRouter});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isNavigatingToLogin = false;

  @override
  void initState() {
    super.initState();
    SessionExpiryNotifier.notifier.addListener(_handleSessionExpiry);
  }

  @override
  void dispose() {
    SessionExpiryNotifier.notifier.removeListener(_handleSessionExpiry);
    super.dispose();
  }

  Future<void> _handleSessionExpiry() async {
    if (_isNavigatingToLogin) return;

    _isNavigatingToLogin = true;
    try {
      await CacheHelper.deleteUserModel();
      _navigateToLogin();
    } finally {
      _isNavigatingToLogin = false;
    }
  }

  void _handleUnauthenticatedState(
    BuildContext context,
    UserAuthStatusState state,
  ) {
    if (state is! UserAuthStatusLoggedOut || _isNavigatingToLogin) {
      return;
    }
    _isNavigatingToLogin = true;
    _navigateToLogin();
    _isNavigatingToLogin = false;
  }

  void _navigateToLogin() {
    CacheHelper.navigatorKey.currentState?.pushNamedAndRemoveUntil(
      Routes.loginUi,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<ThemeCubit>()),
        ...ProviderList().providers,
      ],
      child: BlocListener<UserAuthStatusBloc, UserAuthStatusState>(
        listener: _handleUnauthenticatedState,
        child: ScreenUtilInit(
          designSize: const Size(575, 812),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (_,_) {
            return BlocBuilder<ThemeCubit, ThemeMode>(
              builder: (context, themeMode) {
                return MaterialApp(
                  navigatorKey: CacheHelper.navigatorKey,
                  debugShowCheckedModeBanner: false,
                  theme: AppTheme.lightTheme,
                  darkTheme: AppTheme.darkTheme,
                  themeMode: themeMode,
                  initialRoute: Routes.splashScreen,
                  onGenerateRoute: widget.appRouter.generateRoute,
                  locale: context.locale,
                  supportedLocales: context.supportedLocales,
                  localizationsDelegates: context.localizationDelegates,
                );
              },
            );
          },
        ),
      ),
    );
  }
}
