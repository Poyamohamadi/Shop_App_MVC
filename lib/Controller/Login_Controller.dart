import 'package:dio/dio.dart';
import 'package:my_app/Model/Login_Model.dart';
import 'package:my_app/Model/User_Model.dart';

class AuthService {
  static var dio = Dio();

  static Future<UserModel> getASingleUser(int id) async {
    Response response = await dio.get("https://fakestoreapi.com/users/$id");
    return UserModel.fromJson(response.data);
  }

  static Future<void> addNewUser(CreateAccount account) async {
    await dio.post('https://fakestoreapi.com/users', data: account.toJson());
  }

  static Future<void> updateUser(int id, UserModel user) async {
    await dio.put("https://fakestoreapi.com/users/$id", data: user.toJson());
  }

  static Future<bool> login(LoginRequest request) async {
    try {
      Response response = await dio.post(
        "https://fakestoreapi.com/auth/login",
        data: request.toJson(),
      );
      String token = response.data["token"];
      await TokenStorage.save(token);
      return true;
    } catch (_) {
      return false;
    }
  }

  static Future<void> logout() async {
    await TokenStorage.clear();
  }

  static Future<UserModel> getAccount() async {
    String token = await TokenStorage.get() as String;
    Response response = await dio.get(
      'https://fakestoreapi.com/users',
      options: Options(headers: {"Authoriztion": "Bearer $token"}),
    );
    return UserModel.fromJson(response.data);
  }
}
