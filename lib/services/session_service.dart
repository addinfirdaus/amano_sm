import 'package:shared_preferences/shared_preferences.dart';

class SessionService {

  static const String keyEmail =
      "email";

  static const String keyNik =
      "nik";

  static const String keyNama =
      "nama";

  Future<void> saveEmail(
      String email) async {

    final pref =
    await SharedPreferences.getInstance();

    await pref.setString(
      keyEmail,
      email,
    );
  }

  Future<String?> getEmail() async {

    final pref =
    await SharedPreferences.getInstance();

    return pref.getString(keyEmail);
  }

  Future<void> saveUser({
    required String nik,
    required String nama,
  }) async {

    final pref =
    await SharedPreferences.getInstance();

    await pref.setString(
      keyNik,
      nik,
    );

    await pref.setString(
      keyNama,
      nama,
    );
  }

  Future<String?> getNik() async {

    final pref =
    await SharedPreferences.getInstance();

    return pref.getString(keyNik);
  }

  Future<String?> getNama() async {

    final pref =
    await SharedPreferences.getInstance();

    return pref.getString(keyNama);
  }

  Future<void> clearUser() async {

    final pref =
    await SharedPreferences.getInstance();

    await pref.remove(keyNik);
    await pref.remove(keyNama);
  }

  Future<void> clearAll() async {

    final pref =
    await SharedPreferences.getInstance();

    await pref.clear();
  }
}