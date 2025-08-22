import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mini_mall_frontend/features/profile/presentation/blocs/profile_bloc.dart';
import 'package:mini_mall_frontend/features/profile/presentation/blocs/profile_events.dart';
import 'package:mini_mall_frontend/features/profile/presentation/blocs/profile_state.dart';
import 'package:mini_mall_frontend/l10n/app_localizations.dart';

class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.selectLanguage)),
      body: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          if (state is ProfileAuthenticated) {
            return _buildLocaleSelectionView(context, state);
          } else if (state is ProfileLoading) {
            return const Center(child: CircularProgressIndicator());
          } else {
            return Center(
              child: Text(AppLocalizations.of(context)!.failedToLoadProfile),
            );
          }
        },
      ),
    );
  }

  Widget _buildLocaleSelectionView(
    BuildContext context,
    ProfileAuthenticated state,
  ) {
    final List<Map<String, String>> locales = [
      {"code": 'en', "name": 'English'},
      {"code": 'zh', "name": '中文'},
    ];

    return Column(
      children: locales.map((locale) {
        return ListTile(
          title: Text(locale['name']!),
          leading: Radio<String>(
            value: locale["code"]!,
            groupValue: state.profile.locale,
            onChanged: (String? value) {
              BlocProvider.of<ProfileBloc>(
                context,
              ).add(ProfileUpdateLocaleEvent(locale: value!));
            },
          ),
        );
      }).toList(),
    );
  }
}
