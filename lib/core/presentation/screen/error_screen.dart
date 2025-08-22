import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_mall_frontend/core/ui/extensions.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_bloc.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_event.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_state.dart';
import 'package:mini_mall_frontend/l10n/app_localizations.dart';

class ErrorScreen extends StatelessWidget {
  final GoException? error;

  const ErrorScreen({super.key, required this.error});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                TextButton(
                  onPressed: () {
                    context.goNamed('home');
                  },
                  child: Row(
                    children: [
                      Text(
                        'Flutter',
                        style: context.typographies.headingSmall.copyWith(
                          color: context.colors.background,
                        ),
                      ),
                      Text(
                        'Actix',
                        style: context.typographies.headingSmall.copyWith(
                          color: context.colors.hint,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                if (state is AuthAuthenticatedState)
                  ElevatedButton(
                    onPressed: () {
                      BlocProvider.of<AuthBloc>(
                        context,
                      ).add(const AuthLogoutEvent());
                    },
                    child: Text(AppLocalizations.of(context)!.logout),
                  ),
              ],
            ),
            backgroundColor: context.colors.primary,
          ),
          body: Center(
            child: Text(
              error != null
                  ? error.toString()
                  : AppLocalizations.of(context)!.defaultError,
            ),
          ),
        );
      },
    );
  }
}
