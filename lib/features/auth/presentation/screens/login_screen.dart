import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:mini_mall_frontend/core/messages/message.dart';
import 'package:mini_mall_frontend/core/platform/platform_info_service.dart';
import 'package:mini_mall_frontend/core/widgets/custom_text_field.dart';
import 'package:mini_mall_frontend/core/widgets/global_snack_bar.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_bloc.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_event.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_state.dart';
import 'package:mini_mall_frontend/features/auth/presentation/widgets/auth_page_controls.dart';
import 'package:mini_mall_frontend/features/auth/presentation/widgets/background.dart';
import 'package:mini_mall_frontend/features/auth/presentation/widgets/successful_login_animation.dart';
import 'package:mini_mall_frontend/l10n/app_localizations.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _startSuccessAnimation = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authMessage = context.select((AuthBloc bloc) => bloc.state.message);
    const double breakpoint = 720.0;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          const Background(),
          AnimatedOpacity(
            opacity: _startSuccessAnimation ? 0.0 : 1.0,
            duration: const Duration(milliseconds: 400),
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > breakpoint) {
                  return Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: 1200,
                        minHeight: 600,
                      ),
                      child: _buildDesktopLayout(context),
                    ),
                  );
                } else {
                  return _buildMobileLayout(context);
                }
              },
            ),
          ),
          const Positioned(top: 24, right: 24, child: LanguageSelector()),
          const Positioned(bottom: 24, left: 24, child: ThemeSwitcher()),
          SuccessfulLoginAnimation(
            isVisible: _startSuccessAnimation,
            onAnimationComplete: () {
              if (authMessage != null) {
                GlobalSnackBar.show(context, authMessage);
              }
              context.read<AuthBloc>().add(AuthLoginAnimationCompletedEvent());
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Card(
      elevation: 8.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: _buildLottieAnimation(),
              ),
            ),
            const VerticalDivider(
              width: 1,
              thickness: 1,
              color: Colors.black12,
            ),
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 48,
                  vertical: 32,
                ),
                child: _buildLoginForm(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
      child: Padding(
        // 添加一个整体的内边距，确保内容不会紧贴屏幕边缘
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // 添加一个顶部的空白区域，将整个登录框向下推移，避免紧贴状态栏。
            SizedBox(height: MediaQuery.of(context).size.height * 0.07),
            SizedBox(
              // 限制动画高度，避免在小屏上占据过多空间
              height: MediaQuery.of(context).size.height * 0.2,
              child: Hero(
                tag: 'logo_animation',
                child: _buildLottieAnimation(),
              ),
            ),
            _buildLoginForm(context),
          ],
        ),
      ),
    );
  }

  Widget _buildLottieAnimation() {
    return Lottie.asset(
      'assets/lottie/kod.io_logo_reveal.json',
      fit: BoxFit.contain,
    );
  }

  Widget _buildLoginForm(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * 0.02),
        BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthLoginAnimationState) {
              setState(() => _startSuccessAnimation = true);
            } else if (state is AuthUnauthenticatedState &&
                state.message != null) {
              GlobalSnackBar.show(context, state.message!);
            }
          },
          builder: (context, state) {
            if (state is AuthLoadingState) {
              return _buildLoadingView();
            } else {
              return _buildLoginFields(context);
            }
          },
        ),
      ],
    );
  }

  Widget _buildLoadingView() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 100.0),
      child: Center(child: CircularProgressIndicator()),
    );
  }

  Widget _buildLoginFields(BuildContext context) {
    final authBloc = BlocProvider.of<AuthBloc>(context);
    final deviceInfoService = GetIt.instance<DeviceInfoService>();
    final theme = Theme.of(context);

    void triggerLogin() {
      if (_usernameController.text.isEmpty ||
          _passwordController.text.isEmpty) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
            content: Text(
              AppLocalizations.of(context)!.usernameOrPasswordCannotBeEmpty,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(AppLocalizations.of(context)!.ok),
              ),
            ],
          ),
        );
      } else {
        authBloc.add(
          AuthLoginEvent(
            username: _usernameController.text,
            password: _passwordController.text,
            platform: deviceInfoService.deviceInfo.platform.name,
            deviceName: deviceInfoService.deviceInfo.deviceName,
          ),
        );
      }
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(24, 15, 24, 24),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.logIn,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 24),
          CustomTextField(
            controller: _usernameController,
            label: AppLocalizations.of(context)!.username,
          ),
          const SizedBox(height: 16),
          CustomTextField(
            controller: _passwordController,
            label: AppLocalizations.of(context)!.password,
            obscureText: true,
            onFieldSubmitted: (_) => triggerLogin(),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () {
                  GlobalSnackBar.show(
                    context,
                    ErrorMessage(AppLocalizations.of(context)!.forgotPassword),
                  );
                },
                child: Text(
                  AppLocalizations.of(context)!.forgotPassword,
                  style: TextStyle(color: theme.colorScheme.primary),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: triggerLogin,
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 48),
            ),
            child: Text(AppLocalizations.of(context)!.logIn),
          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.02),
          _buildBottomLinks(context),
        ],
      ),
    );
  }

  Widget _buildBottomLinks(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () => context.goNamed('register'),
            child: Text(
              AppLocalizations.of(context)!.register,
              style: const TextStyle(
                color: Colors.blue,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
