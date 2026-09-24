part of 'check_otp_valid_bloc.dart';

@immutable
abstract class CheckOtpValidEvent {}

class CheckOtpValid extends CheckOtpValidEvent {
  final String otp;
  CheckOtpValid({required this.otp,});}