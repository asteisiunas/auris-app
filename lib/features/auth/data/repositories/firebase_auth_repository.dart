import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase;
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/user_model.dart';

@LazySingleton(as: AuthRepository)
class FirebaseAuthRepository implements AuthRepository {
  final firebase.FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;
  final FacebookAuth _facebookAuth;
  final FirebaseFirestore _firestore;

  FirebaseAuthRepository(
    this._firebaseAuth,
    this._googleSignIn,
    this._facebookAuth,
    this._firestore,
  );

  @override
  Stream<User?> get userStateChanges => _firebaseAuth.authStateChanges().map(
        (firebaseUser) => firebaseUser != null ? UserModel.fromFirebase(firebaseUser) : null,
      );

  @override
  Future<Either<Failure, User>> signInWithGoogle() async {
    try {
      print('FirebaseAuthRepository: Starting signInWithGoogle');
      // For Web, we sometimes need to trigger the sign in differently or provide clientId
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return Left(AuthFailure());

      final googleAuth = await googleUser.authentication;
      final credential = firebase.GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _firebaseAuth.signInWithCredential(credential);
      final user = userCredential.user;

      if (user != null) {
        final userModel = UserModel.fromFirebase(user);
        await _updateUserData(userModel);
        return Right(userModel);
      }
      return Left(AuthFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, User>> signInWithFacebook() async {
    try {
      final loginResult = await _facebookAuth.login();
      if (loginResult.status == LoginStatus.success) {
        final credential = firebase.FacebookAuthProvider.credential(loginResult.accessToken!.tokenString);
        final userCredential = await _firebaseAuth.signInWithCredential(credential);
        final user = userCredential.user;

        if (user != null) {
          final userModel = UserModel.fromFirebase(user);
          await _updateUserData(userModel);
          return Right(userModel);
        }
      }
      return Left(AuthFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await Future.wait([
        _firebaseAuth.signOut(),
        _googleSignIn.signOut(),
        _facebookAuth.logOut(),
      ]);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  Future<void> _updateUserData(User user) async {
    await _firestore.collection('users').doc(user.id).set({
      'email': user.email,
      'name': user.name,
      'photoUrl': user.photoUrl,
      'lastLogin': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
}
