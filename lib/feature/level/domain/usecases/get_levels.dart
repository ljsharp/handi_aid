import 'package:dartz/dartz.dart';
import 'package:handi_ai/feature/level/domain/entities/level.dart';
import 'package:handi_ai/feature/level/domain/repositories/level_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetLevels {
  final LevelRepository repository;
  GetLevels(this.repository);

  Future<Either<Exception, List<Level>>> call() async {
    return repository.getLevels();
  }
}
