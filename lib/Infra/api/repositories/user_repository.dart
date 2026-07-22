import '../models/user_model.dart';
import '../services/user_service.dart';

class UserRepository {
  UserRepository._();

  static Future<void> saveUser(UserModel user) async {
    await UserService.saveUser(user);
  }

  static Future<UserModel?> getUser() async {
    return await UserService.getUser();
  }
}
