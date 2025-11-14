import 'package:hive/hive.dart';
import '../../domain/entities/lesson_entity.dart';

part 'lesson_model.g.dart';

@HiveType(typeId: 3)
class LessonModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String? description;

  @HiveField(3)
  String videoPath;

  @HiveField(4)
  String category;

  @HiveField(5)
  String? thumbnail;

  @HiveField(6)
  String? duration;

  @HiveField(7)
  List<String>? keySigns;

  LessonModel({
    required this.id,
    required this.title,
    this.description,
    required this.videoPath,
    required this.category,
    this.thumbnail,
    this.duration,
    this.keySigns,
  });

  LessonEntity toEntity() => LessonEntity(
    id: id,
    title: title,
    description: description,
    videoPath: videoPath,
    category: category,
    thumbnail: thumbnail,
    duration: duration,
    keySigns: keySigns,
  );

  factory LessonModel.fromEntity(LessonEntity entity) => LessonModel(
    id: entity.id,
    title: entity.title,
    description: entity.description,
    videoPath: entity.videoPath,
    category: entity.category,
    thumbnail: entity.thumbnail,
    duration: entity.duration,
    keySigns: entity.keySigns,
  );
}
