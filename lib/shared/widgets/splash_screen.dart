import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';



import '../../app/routing/routes.dart';
import '../../core/storage/cache_helper.dart';
import '../../core/theme/app_images.dart';
import '../../core/utils/navigator.dart';
import '../../features/auth/login/logic/auth_state_bloc/auth_status_bloc.dart';
import 'system_ui_overlay_styles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyles.lightStatusBarStyle,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<UserAuthStatusBloc>().add(AppStarted());
    });
  }

  void _go(String route) {
    if (!mounted || _navigated) return;
    _navigated = true;
    popAllAndPushName(context, route);
  }

  @override
  Widget build(BuildContext context) {

    return BlocListener<UserAuthStatusBloc, UserAuthStatusState>(
      listenWhen: (prev, curr) => prev.runtimeType != curr.runtimeType,
      listener: (context, state) async {
        // لو عايز تضمن إن الـ splash يقعد 1 ثانية قبل التحويل:
        // await Future.delayed(const Duration(milliseconds: 100));

        if (state is UserAuthStatusAuthenticated) {
          if (CacheHelper.accessToken?.isNotEmpty == true) {
            _go(Routes.basicBottomNavigationBar);
          } else {
            await CacheHelper.deleteUserModel();
            _go(Routes.loginUi);
          }
        }
        else if (state is UserAuthStatusUnAuthenticatedFirstTime) {
          await CacheHelper.deleteUserModel();
          _go(Routes.onboarding);
        } else if (state is UserAuthStatusUnAuthenticated) {
          await CacheHelper.deleteUserModel();
          _go(Routes.loginUi);
        }
        await Future.delayed(const Duration(milliseconds: 10));
      },
      child: Scaffold(
        body: Center(
          child: SvgPicture.asset(AppImages.appLogo),
        ),
      ),
    );
  }
}
