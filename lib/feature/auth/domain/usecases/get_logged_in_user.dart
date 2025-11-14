import 'package:dartz/dartz.dart';
import 'package:handi_ai/core/error/failure/failure.dart';
import 'package:handi_ai/feature/auth/domain/entities/user.dart';
import 'package:handi_ai/feature/auth/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetLoggedInUser {
  final AuthRepository repository;

  GetLoggedInUser(this.repository);

  Future<Either<Failure, User?>> call() {
    return repository.getLoggedInUser();
  }
}
