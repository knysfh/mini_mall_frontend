import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ErrorDialogManager {
  static void showUnsupportedDeviceDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('不支持的设备'),
          content: const Text('当前设备不支持此应用，将退出程序。'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                SystemNavigator.pop();
              },
              child: const Text('确定'),
            ),
          ],
        );
      },
    );
  }
}
