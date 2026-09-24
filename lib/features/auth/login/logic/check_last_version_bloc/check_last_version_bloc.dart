import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:environment/core/network/bloc_helper.dart';
import 'package:environment/features/auth/login/data/repositories/login_repo.dart';
import 'package:environment/features/auth/login/data/models/app_version_model.dart';

part 'check_last_version_event.dart';
part 'check_last_version_state.dart';

class CheckLastVersionBloc extends Bloc<CheckLastVersionEvent, CheckLastVersionState> {
  CheckLastVersionBloc(this._loginRepo) : super(CheckLastVersionInitial()) {
    on<CheckLastVersion>(_onCheckLastVersion);
  }
  final LoginRepo _loginRepo;
  Future<void> _onCheckLastVersion(
      CheckLastVersion event,
      Emitter<CheckLastVersionState> emit,
      ) async {
    await BlocHelper().handleRequestWithData<CheckLastVersionState, AppVersionModel>(
      request: _loginRepo.appVersion,
      mapData: (response) => AppVersionModel.fromJson(response['results']),
      emit: emit,
      loadingState: CheckLastVersionLoading(),
      failedState: (msg) => CheckLastVersionFailed(error: msg),
      successState: (data) => CheckLastVersionSuccess(versionModel: data ),
    );
  }
}


bool isUpdateRequired({required String currentVersion,required String serverVersion}) {
  final current = currentVersion.split('.').map(int.parse).toList();
  final server = serverVersion.split('.').map(int.parse).toList();

  final maxLength = current.length > server.length
      ? current.length
      : server.length;

  while (current.length < maxLength) {
    current.add(0);
  }

  while (server.length < maxLength) {
    server.add(0);
  }

  for (int i = 0; i < maxLength; i++) {
    if (server[i] > current[i]) {
      return true;
    }
    if (server[i] < current[i]) {
      return false;
    }
  }

  return false;
}
