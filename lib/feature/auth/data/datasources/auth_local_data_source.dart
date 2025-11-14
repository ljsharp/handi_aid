import 'package:handi_ai/feature/auth/data/models/user_model.dart';
import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';

abstract class AuthLocalDataSource {
  Future<UserModel?> getLoggedInUser();
  Future<void> saveUser(UserModel user);
  Future<void> deleteUser();
}

@LazySingleton(as: AuthLocalDataSource)
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final Box<UserModel> box;

  AuthLocalDataSourceImpl(@Named('userBox') this.box);

  @override
  Future<UserModel?> getLoggedInUser() async {
    return box.get('user');
  }

  @override
  Future<void> saveUser(UserModel user) async {
    await box.put('user', user);
  }

  @override
  Future<void> deleteUser() async {
    await box.delete('user');
  }
}
