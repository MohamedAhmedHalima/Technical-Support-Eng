part of 'auth_status_bloc.dart';

@immutable
abstract class UserAuthStatusEvent {}

class AppStarted extends UserAuthStatusEvent {}

class LogOUt extends UserAuthStatusEvent {}

