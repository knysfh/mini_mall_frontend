import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_bloc.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_event.dart';
import 'package:mini_mall_frontend/features/profile/presentation/blocs/profile_bloc.dart';
import 'package:mini_mall_frontend/features/profile/presentation/blocs/profile_state.dart';
import 'package:mini_mall_frontend/l10n/app_localizations.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Text(AppLocalizations.of(context)!.profileSettings),
          ),
          body: ListView(
            children: [
              ListTile(
                title: Text(AppLocalizations.of(context)!.language),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  context.goNamed('language');
                },
              ),
              ListTile(
                title: Text(AppLocalizations.of(context)!.theme),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  context.goNamed('theme');
                },
              ),
              ListTile(
                title: Text(AppLocalizations.of(context)!.changePassword),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  context.goNamed('password');
                },
              ),
              ListTile(
                title: Text(AppLocalizations.of(context)!.about),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  context.goNamed('about');
                },
              ),
              ListTile(
                title: Text(AppLocalizations.of(context)!.logout),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  BlocProvider.of<AuthBloc>(
                    context,
                  ).add(const AuthLogoutEvent());
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
