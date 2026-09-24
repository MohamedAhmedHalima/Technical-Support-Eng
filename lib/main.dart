import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_ce_flutter/adapters.dart';

import 'package:environment/app/app.dart';
import 'package:environment/app/di/service_locator.dart';
import 'package:environment/app/routing/app_routes.dart';
import 'package:environment/core/storage/cache_helper.dart';
import 'package:environment/core/storage/hive/hive_db_key.dart';
import 'package:environment/core/theme/app_constances.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  setupServiceLocator();

  await Hive.initFlutter();
  await Hive.openBox(HiveDBKey.dbName);

  await Future.wait([
    CacheHelper.getUserModel(),
    CacheHelper.getThem(),
    CacheHelper.getIsFirstFireBaseToken(),
    CacheHelper.getOnboardingCompleted(),
    CacheHelper.getLang(),
  ]);

  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.manual,
    overlays: SystemUiOverlay.values,
  );
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(
    EasyLocalization(
      supportedLocales: AppConstance.appLangs,
      path: 'assets/translations',
      fallbackLocale: const Locale('ar'),
      startLocale: CacheHelper.lang != null
          ? Locale(CacheHelper.lang!)
          : const Locale('ar'),
      child: MyApp(appRouter: AppRouter()),
    ),
  );
}
