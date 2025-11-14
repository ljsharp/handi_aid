import 'package:dartz/dartz.dart';
import 'package:handi_ai/feature/level/domain/entities/level.dart';
import 'package:handi_ai/feature/level/domain/repositories/level_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class SaveSelectedLevel {
  final LevelRepository repository;
  SaveSelectedLevel(this.repository);

  Future<Either<Exception, void>> call(Level level) async {
    return repository.saveSelectedLevel(level);
  }
}
