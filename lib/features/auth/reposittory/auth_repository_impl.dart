import 'dart:io';

import 'package:grabber/core/models/user_model.dart';
import 'package:grabber/features/auth/data/auth_remote_data_source.dart';
import 'package:grabber/features/auth/reposittory/auth_reposittory.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<void> signUp({
    required File profileImage,
    required String email,
    required String password,
    required String name,
    required String phone,
    required String additionalInfo,
  }) {
    return remoteDataSource.signUp(
      profileImage: profileImage,
      email: email,
      password: password,
      name: name,
      phone: phone,
      additionalInfo: additionalInfo,
    );
  }

  @override
  Future<String> login({required String email, required String password}) {
    return remoteDataSource.login(email: email, password: password);
  }

  @override
  Future<String> initiatePhoneVerification(String phoneNumber) {
    return remoteDataSource.initiatePhoneVerification(phoneNumber);
  }

  @override
  Future<UserModel?> loginWithPhoneNumber(String verificationId, String otp) {
    return remoteDataSource.loginWithPhoneNumber(verificationId, otp);
  }

  @override
  Future<void> storeUserData(UserModel user) {
    return remoteDataSource.storeUserData(user);
  }

  @override
  Future<void> resetPassword({required String email}) {
    return remoteDataSource.resetPassword(email);
  }

  @override
  Future<void> logout() {
    return remoteDataSource.logout();
  }
}
