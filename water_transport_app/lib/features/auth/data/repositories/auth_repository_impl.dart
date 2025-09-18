import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:water_transport_app/core/error/failures.dart';
import 'package:water_transport_app/core/services/firebase_service.dart';
import 'package:water_transport_app/core/services/storage_service.dart';
import 'package:water_transport_app/features/auth/data/models/user_model.dart';
import 'package:water_transport_app/features/auth/domain/entities/user.dart';
import 'package:water_transport_app/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseService firebaseService;
  final StorageService storageService;

  AuthRepositoryImpl(this.firebaseService, this.storageService);

  @override
  Future<Either<Failure, User>> login(String email, String password) async {
    try {
      final userCredential = await firebaseService.signInWithEmailAndPassword(email, password);

      if (userCredential.user == null) {
        return Left(AuthFailure('فشل تسجيل الدخول'));
      }

      // Get user data from Firestore
      final userDoc = await firebaseService.driversCollection
          .doc(userCredential.user!.uid)
          .get();

      if (!userDoc.exists) {
        // Check if admin
        final adminDoc = await firebaseService.driversCollection
            .doc('admin_${userCredential.user!.uid}')
            .get();

        if (!adminDoc.exists) {
          return Left(AuthFailure('المستخدم غير موجود'));
        }

        final adminData = adminDoc.data() as Map<String, dynamic>;
        final user = UserModel.fromJson(adminData).copyWith(
          id: userCredential.user!.uid,
          role: 'admin',
        );

        await storageService.saveUserData(user);
        return Right(user);
      }

      final userData = userDoc.data() as Map<String, dynamic>;
      final user = UserModel.fromJson(userData).copyWith(
        id: userCredential.user!.uid,
        role: 'driver',
      );

      await storageService.saveUserData(user);
      return Right(user);
    } on FirebaseAuthException catch (e) {
      return Left(AuthFailure(_getAuthErrorMessage(e.code)));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await firebaseService.signOut();
      await storageService.clearUserData();
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, User>> getCurrentUser() async {
    try {
      final user = await storageService.getUserData();
      if (user == null) {
        return Left(AuthFailure('لا يوجد مستخدم مسجل'));
      }
      return Right(user);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> isLoggedIn() async {
    try {
      final isLoggedIn = await storageService.isLoggedIn;
      return Right(isLoggedIn);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  String _getAuthErrorMessage(String code) {
    switch (code) {
      case 'user-not-found':
        return 'المستخدم غير موجود';
      case 'wrong-password':
        return 'كلمة المرور غير صحيحة';
      case 'invalid-email':
        return 'البريد الإلكتروني غير صالح';
      case 'user-disabled':
        return 'حساب المستخدم معطل';
      case 'too-many-requests':
        return 'محاولات كثيرة، يرجى المحاولة لاحقاً';
      default:
        return 'فشل تسجيل الدخول: $code';
    }
  }
}
