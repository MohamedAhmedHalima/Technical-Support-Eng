part of 'manual_sign_in_bloc.dart';

@immutable
abstract class ManualSignInEvent {}

class ManualSignIn extends ManualSignInEvent {
  final String email;
  final String password;
  final bool isRemember;


  ManualSignIn({required this.email, required this.password, required this.isRemember});}