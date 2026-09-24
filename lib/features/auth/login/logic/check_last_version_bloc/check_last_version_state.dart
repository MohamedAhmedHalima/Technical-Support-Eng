part of 'check_last_version_bloc.dart';

@immutable
abstract class CheckLastVersionState {}

class CheckLastVersionInitial extends CheckLastVersionState {}

class CheckLastVersionLoading extends CheckLastVersionState {}

class CheckLastVersionSuccess extends CheckLastVersionState {
  final AppVersionModel versionModel;

  CheckLastVersionSuccess({required this.versionModel});
}

class CheckLastVersionFailed extends CheckLastVersionState {
  final String error;
  CheckLastVersionFailed({required this.error});
}

class ConnectionError extends CheckLastVersionState {}