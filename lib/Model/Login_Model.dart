import 'package:just_storage/just_storage.dart';

class LoginRequest {
  String username;
  String password;

  LoginRequest({required this.username, required this.password});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['username'] = username;
    data['password'] = password;
    return data;
  }
}

class TokenStorage {
  static Future<void> save(String token) async {
    final _storage = await JustStorage.encrypted();
    _storage.write('token', token);
  }

  static Future<String?> get() async{
    final _storage = await JustStorage.encrypted();
    return _storage.read('token');
  }

  static Future<bool> hasToken() async {
    final _storage = await JustStorage.encrypted();
    try {
      final String? token = await _storage.read('token');
      return token != null && token.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  static Future<void> clear() async {
    final _storage = await JustStorage.encrypted();
    return _storage.delete("token");
  }
}

class CreateAccount {
  String userName;
  String password;
  String email;
  CreateAccount({
    required this.userName,
    required this.password,
    required this.email,
  });

  Map<String, String> toJson() {
    Map<String, String> data = <String, String>{};
    data["username"] = userName;
    data["password"] = password;
    data["email"] = email;
    return data;
  }
}
