import 'package:hive_flutter/hive_flutter.dart';
import 'package:med_time/model/user_model.dart';

class UserService {
  final Box<UserModel> userBox = Hive.box<UserModel>("users");

  Future<void> adduser(UserModel user) async {
    await userBox.add(user);
  }

  List<UserModel> getUser() {
    return userBox.values.toList();
  }

  bool isEmailExists(String email) {
    return userBox.values.any((user) {
      return user.email.toLowerCase() == email.toLowerCase();
    });
  }
}
