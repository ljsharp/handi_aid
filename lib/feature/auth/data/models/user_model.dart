import 'package:hive/hive.dart';
import 'package:handi_ai/feature/auth/domain/entities/user.dart';

part 'user_model.g.dart';

@HiveType(typeId: 0)
class UserModel extends User {
  @HiveField(0)
  final String userId;

  @HiveField(1)
  final String username;

  @HiveField(2)
  final String level;

  UserModel({required this.userId, required this.username, required this.level})
    : super(id: userId, name: username, levelOfEducation: level);
}
