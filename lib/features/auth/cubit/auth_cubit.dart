import 'dart:io';
import 'package:grabber/core/models/user_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grabber/features/auth/reposittory/auth_reposittory.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository authRepository;

  AuthCubit(this.authRepository) : super(AuthInitial());

  Future<void> signUp({
    required File profileImage,
    required String email,
    required String password,
    required String name,
    required String phone,
    required String additionalInfo,
  }) async {
    emit(AuthLoading());
    try {
      await authRepository.signUp(
        profileImage: profileImage,
        email: email,
        password: password,
        name: name,
        phone: phone,
        additionalInfo: additionalInfo,
      );
      emit(SignUpSuccess());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> login({required String email, required String password}) async {
    emit(AuthLoading());
    try {
      await authRepository.login(email: email, password: password);
      emit(LoginSuccess());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> initiatePhoneVerification(String phoneNumber) async {
    emit(AuthLoading());
    try {
      final verificationId = await authRepository.initiatePhoneVerification(
        phoneNumber,
      );
      emit(PhoneVerificationInitiated(verificationId));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> verifyOtp(String verificationId, String otp) async {
    emit(AuthLoading());
    try {
      final user = await authRepository.loginWithPhoneNumber(
        verificationId,
        otp,
      );
      if (user == null) {
        emit(const AuthError('User profile not found. Please sign up.'));
      } else {
        emit(PhoneVerificationSuccess());
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> storeUserData(UserModel user) async {
    emit(AuthLoading());
    try {
      await authRepository.storeUserData(user);
      emit(SignUpSuccess());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> logout() async {
    emit(AuthLoading());
    try {
      await authRepository.logout();
      emit(LogoutSuccess());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> resetPassword({required String email}) async {
    emit(AuthLoading());
    try {
      await authRepository.resetPassword(email: email);
      emit(ResetPasswordSuccess());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}
