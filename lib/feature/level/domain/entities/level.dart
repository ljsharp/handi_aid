import 'package:freezed_annotation/freezed_annotation.dart';
part 'level.freezed.dart';

@freezed
class Level with _$Level {
  const factory Level({required String id, required String name}) = _Level;
}
