import 'package:dartz/dartz.dart';
import 'package:handi_ai/core/error/failure/failure.dart';
import 'package:handi_ai/feature/auth/data/datasources/auth_local_data_source.dart';
import 'package:handi_ai/feature/auth/domain/repositories/auth_repository.dart';
import 'package:handi_ai/feature/auth/domain/entities/user.dart';
import 'package:handi_ai/feature/auth/data/models/user_model.dart';
import 'package:uuid/uuid.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Failure, User>> login(String name, String level) async {
    try {
      final user = UserModel(
        userId: const Uuid().v4(),
        username: name,
        level: level,
      );
      await localDataSource.saveUser(user);
      return Right(user);
    } catch (e) {
      return Left(Failure('Login failed: $e'));
    }
  }

  @override
  Future<Either<Failure, User?>> getLoggedInUser() async {
    try {
      final user = await localDataSource.getLoggedInUser();
      return Right(user);
    } catch (e) {
      return Left(Failure('Unable to fetch user: $e'));
    }
  }

  @override
  Future<Either<Failure, Unit>> logout() async {
    try {
      await localDataSource.deleteUser();
      return Right(unit);
    } catch (e) {
      return Left(Failure('Logout failed: $e'));
    }
  }
}
