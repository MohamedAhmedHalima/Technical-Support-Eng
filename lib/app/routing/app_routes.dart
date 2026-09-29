import 'package:flutter/material.dart';
import 'package:environment/core/session/auth_route_guard.dart';
import 'package:environment/features/auth/login/data/models/login_model.dart';
import 'package:environment/features/auth/login/presentation/login_page.dart';
import 'package:environment/features/auth/otp/presentation/otp_page.dart';
import 'package:environment/features/onboarding/presentation/onboarding_screen.dart';

import 'package:environment/features/settings/presentation/settings_page.dart';
import 'package:environment/features/support/presentation/create_ticket.dart';
import 'package:environment/features/support/presentation/regular_questions_page.dart';
import 'package:environment/features/support/presentation/tec_support_ui.dart';
import 'package:environment/features/support/presentation/ticket_history.dart';

import 'package:environment/app/navigation/basic_bottom_navigation_bar.dart';

import 'package:environment/features/search/presentation/search_page.dart';
import 'package:environment/features/task_details/presentation/task_details_page.dart';
import 'package:environment/shared/widgets/splash_screen.dart';
import 'routes.dart';

class AppRouter {
  AppRouter({AuthRouteGuard? authRouteGuard})
      : _authRouteGuard = authRouteGuard ?? const AuthRouteGuard();

  final AuthRouteGuard _authRouteGuard;

  Route generateRoute(RouteSettings settings) {
    if (!_authRouteGuard.canAccess(settings.name)) {
      return MaterialPageRoute(builder: (_) => const LoginUi());
    }

    switch (settings.name) {
      case Routes.splashScreen:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case Routes.onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());

      case Routes.basicBottomNavigationBar:
        return MaterialPageRoute(builder: (_) => BasicBottomNavigationBar());

      case Routes.searchPage:
        return MaterialPageRoute(builder: (_) => SearchPage());

      case Routes.taskDetailsPage:
        return MaterialPageRoute(builder: (_) => const TaskDetailsPage());

      case Routes.loginUi:
        return MaterialPageRoute(builder: (_) => const LoginUi());

      case Routes.otpPage:
        final arguments = settings.arguments;
        if (arguments is! UserResult) {
          return _invalidArgumentsRoute(Routes.otpPage);
        }
        return MaterialPageRoute(
          builder: (_) => OtpPage(loginModel: arguments),
        );


      case Routes.settingPage:
        return MaterialPageRoute(builder: (_) => const SettingPage());


      case Routes.tecSupportUi:
        return MaterialPageRoute(builder: (_) => const TecSupportUi());

      case Routes.createTicket:
        return MaterialPageRoute(builder: (_) => const CreateTicket());

      case Routes.regularQuestionsPage:
        final arguments = settings.arguments;
        if (arguments is! List<QuestionsModel>) {
          return _invalidArgumentsRoute(Routes.regularQuestionsPage);
        }
        return MaterialPageRoute(
          builder: (_) => RegularQuestionsPage(questionsList: arguments),
        );

      case Routes.ticketHistory:
        final arguments = settings.arguments;
        if (arguments is! List<TicketModel>) {
          return _invalidArgumentsRoute(Routes.ticketHistory);
        }
        return MaterialPageRoute(
          builder: (_) => TicketHistory(ticketList: arguments),
        );

      default:
        return _routeNotFoundRoute(settings.name);
    }
  }

  Route _invalidArgumentsRoute(String routeName) {
    return MaterialPageRoute(
      builder: (context) => Scaffold(
        appBar: AppBar(),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Invalid arguments for: $routeName'),
          ),
        ),
      ),
    );
  }

  Route _routeNotFoundRoute(String? routeName) {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        body: Center(
          child: Text('Route not found: ${routeName ?? 'unknown'}'),
        ),
      ),
    );
  }
}
