import 'package:favorite_food/states/ui_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Settingscreen extends StatelessWidget {
  const Settingscreen({super.key});

  @override
  Widget build(BuildContext context) {
    UiProvider uiProvider = Provider.of<UiProvider>(context);
    uiProvider.checkDarkMode();
    return Scaffold(
      backgroundColor: uiProvider.defaultBackgroundColor,
      appBar: AppBar(
        backgroundColor: uiProvider.defaultBackgroundColor,
        iconTheme: IconThemeData(color: uiProvider.defaultTextColor),
        centerTitle: true,
        title: Text(
          "Settings",
          style: TextStyle(color: uiProvider.defaultTextColor),
        ),
      ),
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Mode Gelap",
                  style: TextStyle(
                    fontSize: 18,
                    color: uiProvider.defaultTextColor,
                  ),
                ),
                Switch(
                  value: uiProvider.isDarkModeSwitched,
                  onChanged: (val) {
                    uiProvider.setDarkMode();
                  },
                  activeThumbColor: Colors.green,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
