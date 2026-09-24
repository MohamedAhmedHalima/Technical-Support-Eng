part of 'check_otp_valid_bloc.dart';

@immutable
abstract class CheckOtpValidState {}

class CheckOtpValidInitial extends CheckOtpValidState {}

class CheckOtpValidLoading extends CheckOtpValidState {}

class CheckOtpValidSuccess extends CheckOtpValidState {}

class CheckOtpValidFailed extends CheckOtpValidState {
  final String error;
  CheckOtpValidFailed({required this.error});
}

class ConnectionError extends CheckOtpValidState {}