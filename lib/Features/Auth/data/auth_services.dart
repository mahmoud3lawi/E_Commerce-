import 'package:e_commerce/Features/Auth/data/user_model.dart';

class AuthService {
  static UserModel? currentUser;

  static void setLoggedInUser(UserModel user) {
    currentUser = user;
  }

  static void logout() {
    currentUser = null;
  }
}