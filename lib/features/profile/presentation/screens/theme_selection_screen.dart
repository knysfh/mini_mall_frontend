import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mini_mall_frontend/features/profile/presentation/blocs/profile_bloc.dart';
import 'package:mini_mall_frontend/features/profile/presentation/blocs/profile_events.dart';
import 'package:mini_mall_frontend/features/profile/presentation/blocs/profile_state.dart';
import 'package:mini_mall_frontend/l10n/app_localizations.dart';

class ThemeSelectionScreen extends StatelessWidget {
  const ThemeSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.selectTheme)),
      body: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          if (state is ProfileAuthenticated) {
            return _buildThemeSelectionView(context, state);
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

  Widget _buildThemeSelectionView(
    BuildContext context,
    ProfileAuthenticated state,
  ) {
    final List<Map<String, String>> themes = [
      {'code': 'light', 'name': AppLocalizations.of(context)!.light},
      {'code': 'dark', 'name': AppLocalizations.of(context)!.dark},
    ];

    return Column(
      children: themes.map((theme) {
        return ListTile(
          title: Text(theme['name']!),
          leading: Radio<String>(
            value: theme['code']!,
            groupValue: state.profile.theme,
            onChanged: (String? value) {
              BlocProvider.of<ProfileBloc>(
                context,
              ).add(ProfileUpdateThemeEvent(theme: value!));
            },
          ),
        );
      }).toList(),
    );
  }
}
