import 'package:flutter/material.dart';
import 'package:mini_mall_frontend/core/ui/colors.dart';
import 'package:mini_mall_frontend/core/ui/theme.dart';

class LightAppTheme extends AppTheme {
  const LightAppTheme()
    : super(
        name: 'light',
        brightness: Brightness.light,
        colors: const AppThemeColors(
          // 主色调
          primarySwatch: Colors.blue,
          primary: Color(0xFF0A84FF),
          secondary: Color(0xFF0A84FF),
          accent: Color(0xFFFF9F0A),

          // 背景色
          background: Color(0xFFF2F2F7),
          backgroundDark: Color(0xFFFFFFFF),

          // 文本色
          text: Color(0xFF000000),
          textOnPrimary: Color(0xFFFFFFFF),

          // 功能性颜色
          disabled: Color(0x3C3C3C43),
          information: Color(0xFF5E5CE6),
          success: Color(0xFF30D158),
          alert: Color(0xFFFFD60A),
          warning: Color(0xFFFF9F0A),
          error: Color(0xFFFF453A),

          // UI 元素
          border: Color(0x4D3C3C43),
          hint: Color(0x993C3C43),
        ),
      );
}
