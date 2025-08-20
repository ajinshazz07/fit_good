import 'package:shared_preferences/shared_preferences.dart';

class UserService {
  static const String _isLoggedIn = "isLoggedIn";
  static const String _email = "email";
  Future<bool> SaveUser(
      {required String email}) async {
    try {
      SharedPreferences sharedPreferences =
      await SharedPreferences.getInstance();
      sharedPreferences.setString(_email, email);
      sharedPreferences.setBool(_isLoggedIn, true);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<Map<String, dynamic>> getuser() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String? email = sharedPreferences.getString(_email);

    bool? isLoggedIn = sharedPreferences.getBool(_isLoggedIn);
    return {
      "email": email
    };
  }

  Future<bool> isLoggedin() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getBool(_isLoggedIn) ?? false;
  }

  Future<void> Logout() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setBool(_isLoggedIn, false);
    sharedPreferences.clear();
  }
  static const String _id="id";

  Future<void> updateid(int id) async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    pref.setString(_id, "$id");

  }
  Future<int?> getid() async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    var s=await pref.getString(_id)??0;
    int id=int.parse(s.toString());
    return  id;
  }
}