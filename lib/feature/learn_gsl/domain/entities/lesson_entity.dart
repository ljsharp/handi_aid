import 'package:freezed_annotation/freezed_annotation.dart';
part 'lesson_entity.freezed.dart';

@freezed
class LessonEntity with _$LessonEntity {
  const factory LessonEntity({
    required String id,
    required String title,
    String? description,
    required String videoPath, // local or asset path
    required String category,
    String? thumbnail, // local or asset path
    String? duration, // e.g., "5 min"
    List<String>? keySigns,
  }) = _LessonEntity;
}
