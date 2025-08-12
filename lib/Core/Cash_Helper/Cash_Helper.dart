import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class CashHelper {
  static SharedPreferences? sharedPreferences;
  static const String userData = "userData";

  init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  static void saveData({
    required String key,
    required dynamic value,
  }) async {
    sharedPreferences = await SharedPreferences.getInstance();

    sharedPreferences!.setString(key, value);
  }

  static dynamic getData({
    required String key,
  }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    return prefs.getString(key);
  }
}
