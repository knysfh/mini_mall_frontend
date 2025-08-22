import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_mall_frontend/core/platform/platform_info_service.dart';
import 'package:mini_mall_frontend/core/ui/extensions.dart';
import 'package:mini_mall_frontend/core/widgets/global_snack_bar.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_bloc.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_state.dart';
import 'package:mini_mall_frontend/features/profile/presentation/blocs/profile_bloc.dart';
import 'package:mini_mall_frontend/features/profile/presentation/blocs/profile_state.dart';
import 'package:mini_mall_frontend/l10n/app_localizations.dart';

class RootScreen extends StatelessWidget {
  final Widget child;

  const RootScreen({super.key, required this.child});

  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.path;
    if (location.startsWith('/home')) {
      return 0;
    }
    if (location.startsWith('/orders')) {
      return 1;
    }
    if (location.startsWith('/benefits')) {
      return 2;
    }
    if (location.startsWith('/profile')) {
      return 3;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final DeviceInfoService deviceInfoService =
        GetIt.instance<DeviceInfoService>();
    final DeviceInfo deviceInfo = deviceInfoService.deviceInfo;

    final bool isLargeScreen =
        deviceInfo.platform != DeviceType.androidPhone &&
        deviceInfo.platform != DeviceType.ios;
    void onItemTapped(int index) {
      switch (index) {
        case 0:
          context.goNamed('home');
        case 1:
          context.goNamed('orders');
        case 2:
          context.goNamed('benefits');
        case 3:
          context.goNamed('profile');
      }
    }

    return MultiBlocListener(
      listeners: [
        BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            GlobalSnackBar.show(context, state.message);
            if (state is AuthUnauthenticatedState) {
              context.goNamed('login');
            }
          },
        ),
        BlocListener<ProfileBloc, ProfileState>(
          listener: (context, state) {
            GlobalSnackBar.show(context, state.message);
          },
        ),
      ],
      child: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          return Scaffold(
            body: Row(
              children: [
                if (isLargeScreen) ...[
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          context.colors.primary,
                          context.colors.secondary,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: NavigationRail(
                      backgroundColor: Colors.transparent,
                      indicatorColor: context.colors.background,
                      indicatorShape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      useIndicator: true,
                      unselectedLabelTextStyle: TextStyle(
                        color: context.colors.textOnPrimary,
                      ),

                      selectedLabelTextStyle: TextStyle(
                        color: context.colors.textOnPrimary,
                        fontWeight: FontWeight.bold,
                      ),

                      selectedIconTheme: IconThemeData(
                        color: context.colors.primary,
                      ),
                      unselectedIconTheme: IconThemeData(
                        color: context.colors.textOnPrimary,
                      ),
                      selectedIndex: _calculateSelectedIndex(context),
                      onDestinationSelected: onItemTapped,
                      labelType: NavigationRailLabelType.all,
                      destinations: <NavigationRailDestination>[
                        NavigationRailDestination(
                          icon: const Icon(Icons.reorder_outlined),
                          selectedIcon: const Icon(Icons.reorder),
                          label: Text(AppLocalizations.of(context)!.home),
                        ),
                        NavigationRailDestination(
                          icon: const Icon(Icons.assignment_outlined),
                          selectedIcon: const Icon(Icons.assignment),
                          label: Text(AppLocalizations.of(context)!.orders),
                        ),
                        NavigationRailDestination(
                          icon: const Icon(Icons.shopping_bag_outlined),
                          selectedIcon: const Icon(Icons.shopping_bag),
                          label: Text(AppLocalizations.of(context)!.benefits),
                        ),
                        NavigationRailDestination(
                          icon: const Icon(Icons.person_outlined),
                          selectedIcon: const Icon(Icons.person),
                          label: Text(AppLocalizations.of(context)!.profile),
                        ),
                      ],
                    ),
                  ),
                ],
                Expanded(child: child),
              ],
            ),
            bottomNavigationBar: isLargeScreen
                ? null
                : NavigationBar(
                    animationDuration: const Duration(milliseconds: 400),
                    backgroundColor: context.colors.background,
                    indicatorColor: context.colors.primary,
                    indicatorShape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    selectedIndex: _calculateSelectedIndex(context),
                    onDestinationSelected: onItemTapped,
                    destinations: <NavigationDestination>[
                      NavigationDestination(
                        selectedIcon: Icon(
                          Icons.reorder,
                          color: context.colors.textOnPrimary,
                        ),
                        icon: const Icon(Icons.reorder_outlined),
                        label: AppLocalizations.of(context)!.home,
                      ),
                      NavigationDestination(
                        selectedIcon: Icon(
                          Icons.assignment,
                          color: context.colors.textOnPrimary,
                        ),
                        icon: const Icon(Icons.assignment_outlined),
                        label: AppLocalizations.of(context)!.orders,
                      ),
                      NavigationDestination(
                        selectedIcon: Icon(
                          Icons.shopping_bag,
                          color: context.colors.textOnPrimary,
                        ),
                        icon: const Icon(Icons.shopping_bag_outlined),
                        label: AppLocalizations.of(context)!.benefits,
                      ),
                      NavigationDestination(
                        selectedIcon: Icon(
                          Icons.person,
                          color: context.colors.textOnPrimary,
                        ),
                        icon: const Icon(Icons.person_outlined),
                        label: AppLocalizations.of(context)!.profile,
                      ),
                    ],
                  ),
          );
        },
      ),
    );
  }
}
