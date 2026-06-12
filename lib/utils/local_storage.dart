import 'package:get_storage/get_storage.dart';

class LocalStorage {
  static final GetStorage box = GetStorage();

  static const String isLogin = "isLogin";
  static const String uniqueId = "uniqueId";
  static const String name = "name";
  static const String role = "role";

  /// Save Login
  static void saveLogin({
    required String uniqueIdValue,
    required String fullName,
    required String roleValue,
  }) {
    box.write(isLogin, true);
    box.write(uniqueId, uniqueIdValue);
    box.write(name, fullName);
    box.write(role, roleValue);
  }

  /// Logout
  static void logout() {
    box.erase();
  }

  /// Check Login
  static bool isLoggedIn() {
    return box.read(isLogin) ?? false;
  }

  static String getUniqueId() {
    return box.read(uniqueId) ?? "";
  }

  static String getName() {
    return box.read(name) ?? "";
  }

  static String getRole() {
    return box.read(role) ?? "";
  }
}
