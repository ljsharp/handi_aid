import 'package:hive/hive.dart';
import 'package:handi_ai/feature/level/domain/entities/level.dart';

part 'level_model.g.dart';

@HiveType(typeId: 2)
class LevelModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  LevelModel({required this.id, required this.name});

  factory LevelModel.fromEntity(Level entity) =>
      LevelModel(id: entity.id, name: entity.name);

  Level toEntity() => Level(id: id, name: name);
}
