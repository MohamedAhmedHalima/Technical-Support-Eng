import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:environment/core/storage/cache_helper.dart';
import 'package:environment/core/session/app_startup_destination.dart';

import 'package:environment/features/auth/login/data/models/login_model.dart';


part 'auth_status_event.dart';
part 'auth_status_state.dart';

class UserAuthStatusBloc
    extends Bloc<UserAuthStatusEvent, UserAuthStatusState> {
   late UserResult? userModel;

  UserAuthStatusBloc() : super(UserAuthStatusInitial()) {
    on<AppStarted>((AppStarted event, Emitter<UserAuthStatusState> emit) async {
      userModel = await CacheHelper.getUserModel();
       // await CacheHelper.getInBoardingStatus();

      final destination = AppStartupDestinationResolver.resolve(
        hasValidSession:
            userModel != null && CacheHelper.accessToken?.isNotEmpty == true,
        isOnboardingCompleted: CacheHelper.isOnboardingCompleted,
      );

      if (destination == AppStartupDestination.home) {
        emit (UserAuthStatusAuthenticated(userModel: userModel!));
      } else if (destination == AppStartupDestination.onboarding) {
        emit(UserAuthStatusUnAuthenticatedFirstTime());
      } else {
        emit(UserAuthStatusUnAuthenticated());
        // if(CacheHelper.isShowInBoarding){
        //   emit(UserAuthStatusUnAuthenticatedFirstTime());
        // } else{
        //   emit(UserAuthStatusUnAuthenticated());
        // }
      }
    });
    on<LogOUt>((LogOUt event, Emitter<UserAuthStatusState> emit) async {
      userModel=null;
      emit(UserAuthStatusLoading());
       await CacheHelper.deleteUserModel();
      emit(UserAuthStatusLoggedOut());
    });
  }
}
