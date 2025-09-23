import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class SignUpSuccess extends AuthState {}

class LoginSuccess extends AuthState {}

class PhoneVerificationInitiated extends AuthState {
  final String verificationId;

  const PhoneVerificationInitiated(this.verificationId);

  @override
  List<Object?> get props => [verificationId];
}

class PhoneVerificationSuccess extends AuthState {}

class ResetPasswordSuccess extends AuthState {}

class LogoutSuccess extends AuthState {}

class AuthError extends AuthState {
  final String message;

  const AuthError(this.message);

  @override
  List<Object?> get props => [message];
}
