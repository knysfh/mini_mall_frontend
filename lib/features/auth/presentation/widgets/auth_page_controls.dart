import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mini_mall_frontend/features/profile/presentation/blocs/profile_bloc.dart';
import 'package:mini_mall_frontend/features/profile/presentation/blocs/profile_events.dart';
import 'package:mini_mall_frontend/features/profile/presentation/blocs/profile_state.dart';

class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context) {
    // 语言列表，添加国旗代码和缩写
    final List<Map<String, String>> locales = [
      {'code': 'en', 'name': 'English', 'flag': 'us', 'abbr': 'EN'},
      {'code': 'zh', 'name': '中文', 'flag': 'cn', 'abbr': '中文'},
    ];

    Widget buildLanguageItem(String flagCode, String abbreviation) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 显示SVG国旗
          CountryFlag.fromCountryCode(flagCode, height: 20, width: 30),
          const SizedBox(width: 8.0),
          Text(
            abbreviation,
            style: TextStyle(
              color: Theme.of(context).textTheme.bodyLarge?.color,
            ),
          ),
        ],
      );
    }

    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        String currentLocale = 'en';
        if (state is ProfileAuthenticated) {
          currentLocale = state.profile.locale;
        }

        return DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: currentLocale,
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: Theme.of(context).iconTheme.color,
            ),
            selectedItemBuilder: (BuildContext context) {
              return locales.map<Widget>((locale) {
                return buildLanguageItem(locale['flag']!, locale['abbr']!);
              }).toList();
            },
            items: locales.map((locale) {
              return DropdownMenuItem<String>(
                value: locale['code']!,

                child: Row(
                  children: [
                    CountryFlag.fromCountryCode(
                      locale['flag']!,
                      height: 20,
                      width: 30,
                    ),
                    const SizedBox(width: 12.0),
                    Text(locale['name']!),
                  ],
                ),
              );
            }).toList(),
            onChanged: (String? newValue) {
              if (newValue != null && newValue != currentLocale) {
                // 发送事件以更新语言设置
                context.read<ProfileBloc>().add(
                  ProfileUpdateLocaleEvent(locale: newValue),
                );
              }
            },
          ),
        );
      },
    );
  }
}

// 主题切换开关
class ThemeSwitcher extends StatelessWidget {
  const ThemeSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        bool isDarkMode = false;
        if (state is ProfileAuthenticated) {
          isDarkMode = state.profile.theme == 'dark';
        }

        return GestureDetector(
          onTap: () {
            final newTheme = isDarkMode ? 'light' : 'dark';
            // 发送事件以更新主题设置
            context.read<ProfileBloc>().add(
              ProfileUpdateThemeEvent(theme: newTheme),
            );
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 60,
            height: 30,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: isDarkMode
                  ? Colors.grey[800]
                  : Theme.of(context).colorScheme.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  spreadRadius: 1,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),

            child: Stack(
              children: [
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeIn,
                  top: 3,
                  left: isDarkMode ? 35.0 : 5.0,
                  right: isDarkMode ? 5.0 : 35.0,
                  child: Icon(
                    isDarkMode
                        ? Icons.nightlight_round
                        : Icons.wb_sunny_rounded,
                    color: isDarkMode ? Colors.yellow : Colors.orange,
                    size: 24,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
