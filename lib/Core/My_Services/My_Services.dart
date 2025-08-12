import 'package:shared_preferences/shared_preferences.dart';

class MyServices {
  late SharedPreferences sharedPreferences;

  static final MyServices _instance = MyServices._internal();

  factory MyServices() {
    return _instance;
  }

  MyServices._internal();

  Future<MyServices> init() async {
    sharedPreferences = await SharedPreferences.getInstance();
    return this;
  }

  Future<void> handleFirstRun() async {
    final isFirstRun = sharedPreferences.getBool("isFirstRun") ?? false;

    if (!isFirstRun) {
      print("🧹 First run: Clearing SharedPreferences...");
      await sharedPreferences.clear();
      await sharedPreferences.setBool("isFirstRun", true);
    } else {
      print("✅ Not first run, SharedPreferences intact");
    }

    // printAllSharedPrefs();
  }

  // void printAllSharedPrefs() {
  //   final keys = sharedPreferences.getKeys();
  //   if (keys.isEmpty) {
  //     print("📦 SharedPreferences is EMPTY");
  //   } else {
  //     print("📦 SharedPreferences contents:");
  //     for (var key in keys) {
  //       print("🔑 $key: ${sharedPreferences.get(key)}");
  //     }
  //   }
  // }

  bool isOnboardingCompleted() {
    return sharedPreferences.getString("onboarding") == "1";
  }

  Future<void> completeOnboarding() async {
    await sharedPreferences.setString("onboarding", "1");
  }

  // bool isLoggedIn() {
  //   return sharedPreferences.getBool("isLoggedIn") ?? false;
  // }
  //
  // Future<void> setLoginStatus(bool status) async {
  //   await sharedPreferences.setBool("isLoggedIn", status);
  // }
  //
  // bool isSignedUp() {
  //   return sharedPreferences.getBool("isSignedUp") ?? false;
  // }
  //
  // Future<void> setSignUpStatus(bool status) async {
  //   await sharedPreferences.setBool("isSignedUp", status);
  // }
}
