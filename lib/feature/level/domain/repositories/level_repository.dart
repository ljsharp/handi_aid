import 'package:dartz/dartz.dart';
import 'package:handi_ai/feature/level/domain/entities/level.dart';

abstract class LevelRepository {
  Future<Either<Exception, List<Level>>> getLevels();
  Future<Either<Exception, void>> saveSelectedLevel(Level level);
  Future<Either<Exception, Level?>> getSelectedLevel();
}
