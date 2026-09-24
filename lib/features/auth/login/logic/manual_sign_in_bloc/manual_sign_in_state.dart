part of 'manual_sign_in_bloc.dart';

@immutable
abstract class ManualSignInState {}

class ManualSignInInitial extends ManualSignInState {}

class ManualSignInLoading extends ManualSignInState {}

class ManualSignInSuccess extends ManualSignInState {
  final UserResult result;

  ManualSignInSuccess({required this.result});
}

class ManualSignInFailed extends ManualSignInState {
  final String error;
  ManualSignInFailed({required this.error});
}

class ConnectionError extends ManualSignInState {}