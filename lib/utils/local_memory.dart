import 'package:shared_preferences/shared_preferences.dart';

class LocalMemory {
  void saveDarkMode(bool val) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool("isDark", val);
  }

  Future<bool> getIsDark() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool("isDark")!;
  }
}
