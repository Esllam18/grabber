import 'dart:io';

import 'package:grabber/core/models/user_model.dart';

abstract class AuthRepository {
  Future<void> signUp({
    required File profileImage,
    required String email,
    required String password,
    required String name,
    required String phone,
    required String additionalInfo,
  });

  Future<String> login({required String email, required String password});
  Future<String> initiatePhoneVerification(String phoneNumber);
  Future<UserModel?> loginWithPhoneNumber(String verificationId, String otp);
  Future<void> storeUserData(UserModel user);
  Future<void> resetPassword({required String email});
  Future<void> logout();
}
