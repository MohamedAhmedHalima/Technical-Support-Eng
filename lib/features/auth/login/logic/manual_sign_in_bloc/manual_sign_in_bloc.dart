import 'package:environment/core/storage/cache_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:environment/core/network/bloc_helper.dart';
import 'package:environment/features/auth/login/data/repositories/login_repo.dart';
import 'package:environment/features/auth/login/data/models/login_model.dart';

part 'manual_sign_in_event.dart';
part 'manual_sign_in_state.dart';

class ManualSignInBloc extends Bloc<ManualSignInEvent, ManualSignInState> {
  ManualSignInBloc(this._loginRepo) : super(ManualSignInInitial()) {
    on<ManualSignIn>(_onManualSignIn);
  }

  final LoginRepo _loginRepo;
  Future<void> _onManualSignIn(
    ManualSignIn event,
    Emitter<ManualSignInState> emit,
  ) async {
    await BlocHelper().handleRequestWithData<ManualSignInState, UserResult>(
      request: () =>
          _loginRepo.signIn(email: event.email, password: event.password),
      mapData: (response) => UserResult.fromJson(response['results']),
      emit: emit,
      loadingState: ManualSignInLoading(),
      failedState: (msg) => ManualSignInFailed(error: msg),
      successState: (data) => ManualSignInSuccess(result: data),
      onSuccess: (response) async {
        final String token = response.data['results']['token'];
        CacheHelper.accessToken = token;
      },
    );
  }
}
