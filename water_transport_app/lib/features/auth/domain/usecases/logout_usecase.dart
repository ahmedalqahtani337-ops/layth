import 'package:dartz/dartz.dart';
import 'package:water_transport_app/core/error/failures.dart';
import 'package:water_transport_app/features/auth/domain/repositories/auth_repository.dart';

class LogoutUseCase {
  final AuthRepository repository;

  LogoutUseCase(this.repository);

  Future<Either<Failure, void>> call() {
    return repository.logout();
  }
}
