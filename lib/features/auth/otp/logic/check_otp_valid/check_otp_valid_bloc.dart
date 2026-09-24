import 'package:environment/features/auth/otp/data/repositories/otp_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:environment/core/network/bloc_helper.dart';

part 'check_otp_valid_event.dart';
part 'check_otp_valid_state.dart';

class CheckOtpValidBloc extends Bloc<CheckOtpValidEvent, CheckOtpValidState> {
  CheckOtpValidBloc(this._otpRepo) : super(CheckOtpValidInitial()) {
    on<CheckOtpValid>(_onCheckOtpValid);
  }
  final OtpRepo _otpRepo;
  Future<void> _onCheckOtpValid(
      CheckOtpValid event,
      Emitter<CheckOtpValidState> emit,
      ) async {
    await BlocHelper().handleRequest<CheckOtpValidState>(
      emit: emit,
      loadingState: CheckOtpValidLoading(),
      successState: CheckOtpValidSuccess(),
      failedState: (msg) => CheckOtpValidFailed(error: msg),
      request: () => _otpRepo.otp(otp: event.otp),
    );
  }
}
