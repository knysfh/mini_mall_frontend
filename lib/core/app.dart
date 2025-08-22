import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mini_mall_frontend/core/router.dart';
import 'package:mini_mall_frontend/core/service_locator.dart';
import 'package:mini_mall_frontend/core/ui/themes/dark.dart';
import 'package:mini_mall_frontend/core/ui/themes/light.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_bloc.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_event.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_state.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/register_validation/register_validation_bloc.dart';
import 'package:mini_mall_frontend/features/profile/presentation/blocs/profile_bloc.dart';
import 'package:mini_mall_frontend/features/profile/presentation/blocs/profile_state.dart';
import 'package:mini_mall_frontend/l10n/app_localizations.dart';

class MiniMalecomApp extends StatelessWidget {
  const MiniMalecomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: _createBlocProviders(),
      child: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          return BlocBuilder<AuthBloc, AuthState>(
            builder: (context, authState) {
              Locale locale = PlatformDispatcher.instance.locale;

              final Brightness brightness = MediaQuery.of(
                context,
              ).platformBrightness;
              ThemeData themeData = brightness == Brightness.dark
                  ? const DarkAppTheme().themeData
                  : const LightAppTheme().themeData;

              locale = Locale(state.profile.locale);
              themeData = state.profile.theme == 'dark'
                  ? const DarkAppTheme().themeData
                  : const LightAppTheme().themeData;

              return MaterialApp.router(
                builder: (context, child) {
                  final mediaQuery = MediaQuery.of(context);
                  return MediaQuery(
                    data: mediaQuery.copyWith(
                      padding: EdgeInsets.only(top: mediaQuery.padding.top),
                      viewPadding: EdgeInsets.only(
                        top: mediaQuery.viewPadding.top,
                      ),
                      viewInsets: EdgeInsets.zero,
                    ),
                    child: child!,
                  );
                },
                debugShowCheckedModeBanner: false,
                routerConfig: router,
                locale: locale,
                theme: themeData,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
              );
            },
          );
        },
      ),
    );
  }

  List<BlocProvider> _createBlocProviders() {
    final authBloc = sl<AuthBloc>();
    final authRegisterFormBloc = AuthRegisterFormBloc();
    final profileBloc = ProfileBloc(authBloc: authBloc);

    authBloc.add(AuthInitializeEvent());

    return [
      BlocProvider<AuthRegisterFormBloc>(
        create: (context) => authRegisterFormBloc,
      ),
      BlocProvider<AuthBloc>(create: (context) => authBloc),
      BlocProvider<ProfileBloc>(create: (context) => profileBloc),
    ];
  }
}
