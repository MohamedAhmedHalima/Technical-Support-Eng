part of 'auth_status_bloc.dart';


@immutable
abstract class UserAuthStatusState {}

class UserAuthStatusInitial extends UserAuthStatusState {}

class UserAuthStatusLoading extends UserAuthStatusState {}

class UserAuthStatusAuthenticated extends UserAuthStatusState {
  final UserResult? userModel;
  UserAuthStatusAuthenticated({required this.userModel});
}

class UserAuthStatusUnAuthenticatedFirstTime extends UserAuthStatusState {}
class UserAuthStatusUnAuthenticated extends UserAuthStatusState {}
class UserAuthStatusLoggedOut extends UserAuthStatusState {}

class ConnectionError extends UserAuthStatusState {}
