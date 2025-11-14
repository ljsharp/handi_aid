import 'package:dartz/dartz.dart';
import 'package:handi_ai/feature/level/data/datasources/level_local_data_source.dart';
import 'package:handi_ai/feature/level/data/models/level_model.dart';
import 'package:handi_ai/feature/level/domain/entities/level.dart';
import 'package:handi_ai/feature/level/domain/repositories/level_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: LevelRepository)
class LevelRepositoryImpl implements LevelRepository {
  final LevelLocalDataSource localDataSource;

  LevelRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Exception, List<Level>>> getLevels() async {
    try {
      final models = await localDataSource.getLevels();
      return Right(models.map((m) => m.toEntity()).toList());
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, void>> saveSelectedLevel(Level level) async {
    try {
      await localDataSource.saveSelectedLevel(LevelModel.fromEntity(level));
      return const Right(null);
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, Level?>> getSelectedLevel() async {
    try {
      final model = await localDataSource.getSelectedLevel();
      return Right(model?.toEntity());
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }
}
