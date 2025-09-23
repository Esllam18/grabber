import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:grabber/core/models/user_model.dart';
import 'package:grabber/features/auth/data/auth_remote_data_source.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;
  final FirebaseStorage _storage;

  AuthRemoteDataSourceImpl({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
    FirebaseStorage? storage,
  }) : _auth = auth ?? FirebaseAuth.instance,
       _firestore = firestore ?? FirebaseFirestore.instance,
       _storage = storage ?? FirebaseStorage.instance;

  @override
  Future<void> signUp({
    required File profileImage,
    required String email,
    required String password,
    required String name,
    required String phone,
    required String additionalInfo,
  }) async {
    try {
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);

      final ref = _storage
          .ref()
          .child('users_images')
          .child('${userCredential.user!.uid}.jpg');
      await ref.putFile(profileImage);
      final imageUrl = await ref.getDownloadURL();

      final userModel = UserModel(
        uid: userCredential.user!.uid,
        email: email,
        name: name,
        phone: phone,
        additionalInfo: additionalInfo,
        imageUrl: imageUrl,
      );

      await storeUserData(userModel);
    } on FirebaseAuthException catch (e) {
      throw Exception('Sign-up failed: ${e.message}');
    } on FirebaseException catch (e) {
      throw Exception('Storage/Firestore error: ${e.message}');
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  @override
  Future<String> login({
    required String email,
    required String password,
  }) async {
    try {
      final result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user!.uid;
    } on FirebaseAuthException catch (e) {
      throw Exception('Login failed: ${e.message}');
    } catch (e) {
      throw Exception('An unexpected error occurred: $e');
    }
  }

  @override
  Future<String> initiatePhoneVerification(String phoneNumber) async {
    try {
      Completer<String> completer = Completer();
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          // Auto-verification (e.g., on some Android devices)
          await _auth.signInWithCredential(credential);
          // Optionally emit success or handle in cubit
        },
        verificationFailed: (FirebaseAuthException e) {
          completer.completeError(
            Exception('Phone verification failed: ${e.message}'),
          );
        },
        codeSent: (String verificationId, int? resendToken) {
          completer.complete(verificationId);
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          // Optionally handle timeout
          if (!completer.isCompleted) {
            completer.complete(verificationId);
          }
        },
      );
      return await completer.future;
    } catch (e) {
      throw Exception('An error occurred during phone verification: $e');
    }
  }

  @override
  Future<UserModel?> loginWithPhoneNumber(
    String verificationId,
    String otp,
  ) async {
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: otp,
      );

      UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );

      DocumentSnapshot userDoc = await _firestore
          .collection('users')
          .doc(userCredential.user?.uid)
          .get();

      if (!userDoc.exists) {
        return null;
      }

      return UserModel.fromMap(userDoc.data() as Map<String, dynamic>);
    } on FirebaseAuthException catch (e) {
      throw Exception('Phone authentication failed: ${e.message}');
    } catch (e) {
      throw Exception('An error occurred during phone login: $e');
    }
  }

  @override
  Future<void> storeUserData(UserModel user) async {
    try {
      await _firestore.collection('users').doc(user.uid).set(user.toMap());
    } on FirebaseException catch (e) {
      throw Exception('Failed to store user data: ${e.message}');
    } catch (e) {
      throw Exception('An error occurred while storing user data: $e');
    }
  }

  @override
  Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw Exception('Password reset failed: ${e.message}');
    } catch (e) {
      throw Exception('An error occurred during password reset: $e');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _auth.signOut();
    } catch (e) {
      throw Exception('Logout failed: $e');
    }
  }
}
