import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_mall_frontend/core/presentation/page/fade_transition_page.dart';
import 'package:mini_mall_frontend/core/presentation/screen/error_screen.dart';
import 'package:mini_mall_frontend/core/presentation/screen/root_screen.dart';
import 'package:mini_mall_frontend/core/service_locator.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_bloc.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_state.dart';
import 'package:mini_mall_frontend/features/auth/presentation/screens/login_screen.dart';
import 'package:mini_mall_frontend/features/auth/presentation/screens/register_screen.dart';
import 'package:mini_mall_frontend/features/habits/presentation/habits_screen.dart';
import 'package:mini_mall_frontend/features/home/presentation/blocs/points_task_bloc.dart';
import 'package:mini_mall_frontend/features/home/presentation/screens/home_screen.dart';
import 'package:mini_mall_frontend/features/profile/presentation/screens/about_screen.dart';
import 'package:mini_mall_frontend/features/profile/presentation/screens/language_selection_screen.dart';
import 'package:mini_mall_frontend/features/profile/presentation/screens/password_screen.dart';
import 'package:mini_mall_frontend/features/profile/presentation/screens/profile_screen.dart';
import 'package:mini_mall_frontend/features/profile/presentation/screens/theme_selection_screen.dart';

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

final router = GoRouter(
  initialLocation: '/login',
  refreshListenable: GoRouterRefreshStream(sl<AuthBloc>().stream),
  errorBuilder: (context, state) => ErrorScreen(error: state.error),
  redirect: (context, state) {
    final authState = sl<AuthBloc>().state;

    final isAuthenticated = authState is AuthAuthenticatedState;
    final isUnauthenticated = authState is AuthUnauthenticatedState;

    final unauthenticatedRoutes = ['/login', '/register'];
    final isGoingToUnauthenticatedRoute = unauthenticatedRoutes.contains(
      state.matchedLocation,
    );

    // 场景1：用户未登录，但想访问受保护页面 -> 重定向到 /login
    if (isUnauthenticated && !isGoingToUnauthenticatedRoute) {
      return '/login';
    }

    // 场景2：用户已登录，但访问的是登录/注册页 -> 重定向到 /home
    if (isAuthenticated && isGoingToUnauthenticatedRoute) {
      return '/home';
    }

    // 其他情况，不重定向
    return null;
  },
  routes: [
    ShellRoute(
      pageBuilder: (context, state, child) {
        return FadeTransitionPage(
          key: state.pageKey,
          child: RootScreen(child: child),
        );
      },
      redirect: (context, state) {
        return null;
      },
      routes: [
        GoRoute(
          path: '/home',
          name: 'home',
          pageBuilder: (context, state) => FadeTransitionPage(
            key: state.pageKey,
            child: BlocProvider(
              create: (context) => sl<PointsTaskBloc>(),
              child: const HomeScreen(),
            ),
          ),
        ),
        GoRoute(
          path: '/profile',
          name: 'profile',
          pageBuilder: (context, state) =>
              const NoTransitionPage(child: ProfileScreen()),
          routes: [
            GoRoute(
              path: 'language',
              name: 'language',
              pageBuilder: (context, state) =>
                  FadeTransitionPage(child: const LanguageSelectionScreen()),
            ),
            GoRoute(
              path: 'theme',
              name: 'theme',
              pageBuilder: (context, state) =>
                  FadeTransitionPage(child: const ThemeSelectionScreen()),
            ),
            GoRoute(
              path: 'password',
              name: 'password',
              pageBuilder: (context, state) =>
                  FadeTransitionPage(child: const PasswordScreen()),
            ),
            GoRoute(
              path: 'about',
              name: 'about',
              pageBuilder: (context, state) =>
                  FadeTransitionPage(child: const AboutScreen()),
            ),
          ],
        ),
        GoRoute(
          path: '/orders',
          name: 'orders',
          pageBuilder: (context, state) =>
              FadeTransitionPage(child: HabitsScreen()),
        ),
        GoRoute(
          path: '/benefits',
          name: 'benefits',
          pageBuilder: (context, state) =>
              FadeTransitionPage(child: HabitsScreen()),
        ),
      ],
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      pageBuilder: (context, state) =>
          FadeTransitionPage(child: const LoginScreen()),
    ),
    GoRoute(
      path: '/register',
      name: 'register',
      pageBuilder: (context, state) =>
          FadeTransitionPage(child: const RegisterScreen()),
    ),
  ],
);
