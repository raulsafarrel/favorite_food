import 'package:favorite_food/utils/colors.dart';
import 'package:favorite_food/utils/local_memory.dart';
import 'package:flutter/material.dart';

class UiProvider with ChangeNotifier {
  Color _defaultBackgroundColor = Colors.white;
  Color _defaultTextColor = primaryDarkText;
  bool _isDarkModeSwitched = false;

  // mengambil value (getter)
  bool get isDarkModeSwitched => _isDarkModeSwitched;
  Color get defaultBackgroundColor => _defaultBackgroundColor;
  Color get defaultTextColor => _defaultTextColor;

  // UiProvider() {
  //   checkDarkMode();
  // }

  // ngeset value (setter)
  void setDarkMode() async {
    _isDarkModeSwitched = !_isDarkModeSwitched;
    LocalMemory().saveDarkMode(_isDarkModeSwitched);

    if (await LocalMemory().getIsDark() || _isDarkModeSwitched) {
      _defaultBackgroundColor = darkBackgroundColor;
      _defaultTextColor = primaryLightText;
    } else {
      _defaultBackgroundColor = lightBackgroundColor;
      _defaultTextColor = primaryDarkText;
    }

    notifyListeners();
  }

  void checkDarkMode() async {
    bool isDark = await LocalMemory().getIsDark();

    if (isDark) {
      _defaultBackgroundColor = darkBackgroundColor;
      _defaultTextColor = primaryLightText;
      _isDarkModeSwitched = true;
    } else {
      _defaultBackgroundColor = lightBackgroundColor;
      _defaultTextColor = primaryDarkText;
      _isDarkModeSwitched = false;
    }

    notifyListeners();
  }
}
