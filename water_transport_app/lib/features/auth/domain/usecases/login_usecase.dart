import 'package:dartz/dartz.dart';
import 'package:water_transport_app/core/error/failures.dart';
import 'package:water_transport_app/features/auth/domain/entities/user.dart';
import 'package:water_transport_app/features/auth/domain/repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<Either<Failure, User>> call(String email, String password) {
    return repository.login(email, password);
  }
}
