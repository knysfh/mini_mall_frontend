import 'dart:io';
import 'dart:ui';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';

enum DeviceType {
  windows,
  macos,
  linux,
  androidPhone,
  ios,
  androidTablet,
  ipad,
  web,
  unknown,
}

class DeviceInfo {
  final DeviceType platform;
  final String deviceName;
  final String? model;
  final String? uniqueId;
  final double screenWidth;
  final double screenHeight;

  DeviceInfo({
    required this.platform,
    required this.deviceName,
    this.model,
    this.uniqueId,
    required this.screenWidth,
    required this.screenHeight,
  });
}

class DeviceInfoService {
  late DeviceInfo _deviceInfo;

  final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();

  DeviceType _getAndroidDeviceTypeFromSize(double shortestSide) {
    return shortestSide < 550
        ? DeviceType.androidPhone
        : DeviceType.androidTablet;
  }

  DeviceInfo get deviceInfo => _deviceInfo;

  Future<void> initialize() async {
    final window = PlatformDispatcher.instance.views.first;
    Size size = window.physicalSize / window.devicePixelRatio;
    final shortestSide = (size.height > size.width) ? size.width : size.height;
    final double screenWidth = size.width;
    final double screenHeight = size.height;

    if (kIsWeb) {
      final webInfo = await deviceInfoPlugin.webBrowserInfo;
      _deviceInfo = DeviceInfo(
        platform: DeviceType.web,
        deviceName: webInfo.browserName.name,
        model: webInfo.platform,
        screenWidth: screenWidth,
        screenHeight: screenHeight,
      );
    } else {
      if (Platform.isAndroid) {
        final androidInfo = await deviceInfoPlugin.androidInfo;
        _deviceInfo = DeviceInfo(
          platform: _getAndroidDeviceTypeFromSize(shortestSide),
          deviceName: androidInfo.device,
          model: androidInfo.model,
          uniqueId: androidInfo.id,
          screenWidth: screenWidth,
          screenHeight: screenHeight,
        );
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfoPlugin.iosInfo;
        final isIpad = iosInfo.model.toLowerCase() == "ipad";
        _deviceInfo = DeviceInfo(
          platform: isIpad ? DeviceType.ipad : DeviceType.ios,
          deviceName: iosInfo.name,
          model: iosInfo.model,
          uniqueId: iosInfo.identifierForVendor,
          screenWidth: screenWidth,
          screenHeight: screenHeight,
        );
      } else if (Platform.isWindows) {
        final windowsInfo = await deviceInfoPlugin.windowsInfo;
        _deviceInfo = DeviceInfo(
          platform: DeviceType.windows,
          deviceName: windowsInfo.computerName,
          model: 'Windows ${windowsInfo.productName}',
          uniqueId: windowsInfo.deviceId,
          screenWidth: screenWidth,
          screenHeight: screenHeight,
        );
      } else if (Platform.isMacOS) {
        final macInfo = await deviceInfoPlugin.macOsInfo;
        _deviceInfo = DeviceInfo(
          platform: DeviceType.macos,
          deviceName: macInfo.computerName,
          model: macInfo.model,
          uniqueId: macInfo.systemGUID,
          screenWidth: screenWidth,
          screenHeight: screenHeight,
        );
      } else if (Platform.isLinux) {
        final linuxInfo = await deviceInfoPlugin.linuxInfo;
        _deviceInfo = DeviceInfo(
          platform: DeviceType.linux,
          deviceName: linuxInfo.prettyName,
          model: linuxInfo.machineId,
          uniqueId: linuxInfo.id,
          screenWidth: screenWidth,
          screenHeight: screenHeight,
        );
      } else {
        // 其他未知原生平台（例如 Fuchsia）
        _deviceInfo = DeviceInfo(
          platform: DeviceType.unknown,
          deviceName: 'Unknown Device',
          screenWidth: screenWidth,
          screenHeight: screenHeight,
        );
      }
    }
  }
}
