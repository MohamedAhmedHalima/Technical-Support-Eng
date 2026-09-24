import 'package:get_it/get_it.dart';

import 'package:environment/core/network/api_client.dart';
import 'package:environment/core/theme/theme.dart';
import 'package:environment/features/auth/login/data/repositories/login_repo.dart';
import 'package:environment/features/auth/login/logic/auth_state_bloc/auth_status_bloc.dart';
import 'package:environment/features/auth/login/logic/manual_sign_in_bloc/manual_sign_in_bloc.dart';
import 'package:environment/features/auth/otp/data/repositories/otp_repo.dart';
import 'package:environment/features/auth/otp/logic/check_otp_valid/check_otp_valid_bloc.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerLazySingleton<ApiClient>(DioApiClient.new);

  getIt.registerLazySingleton<LoginRepo>(() => LoginRepo(getIt<ApiClient>()));
  getIt.registerLazySingleton<OtpRepo>(() => OtpRepo(getIt<ApiClient>()));

  getIt.registerFactory<ThemeCubit>(ThemeCubit.new);
  getIt.registerFactory<UserAuthStatusBloc>(UserAuthStatusBloc.new);

  // getIt.registerFactory<CheckLastVersionBloc>(
  //   () => CheckLastVersionBloc(getIt<LoginRepo>()),
  // );
  getIt.registerFactory<ManualSignInBloc>(
    () => ManualSignInBloc(getIt<LoginRepo>()),
  );
  getIt.registerFactory<CheckOtpValidBloc>(
    () => CheckOtpValidBloc(getIt<OtpRepo>()),
  );
}
