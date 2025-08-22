import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:mini_mall_frontend/core/messages/errors/app_error.dart';
import 'package:mini_mall_frontend/core/messages/message.dart';
import 'package:mini_mall_frontend/core/messages/message_mapper.dart';
import 'package:mini_mall_frontend/core/platform/platform_info_service.dart';
import 'package:mini_mall_frontend/core/widgets/custom_text_field.dart';
import 'package:mini_mall_frontend/core/widgets/global_snack_bar.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_bloc.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_event.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_state.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/register_validation/register_validation_bloc.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/register_validation/register_validation_event.dart';
import 'package:mini_mall_frontend/features/auth/presentation/widgets/auth_page_controls.dart';
import 'package:mini_mall_frontend/features/auth/presentation/widgets/background.dart';
import 'package:mini_mall_frontend/features/auth/presentation/widgets/successful_login_animation.dart';
import 'package:mini_mall_frontend/l10n/app_localizations.dart';

final deviceInfoService = GetIt.instance<DeviceInfoService>();

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  bool _startSuccessAnimation = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authMessage = context.select((AuthBloc bloc) => bloc.state.message);
    const double breakpoint = 720.0;

    return Scaffold(
      body: Stack(
        children: [
          const Background(),
          const Positioned(top: 24, right: 24, child: LanguageSelector()),
          const Positioned(bottom: 24, left: 24, child: ThemeSwitcher()),
          AnimatedOpacity(
            opacity: _startSuccessAnimation ? 0.0 : 1.0,
            duration: const Duration(milliseconds: 400),
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > breakpoint) {
                  return _buildDesktopLayout(context);
                } else {
                  return _buildMobileLayout(context);
                }
              },
            ),
          ),
          SuccessfulLoginAnimation(
            isVisible: _startSuccessAnimation,
            onAnimationComplete: () {
              if (authMessage != null) {
                GlobalSnackBar.show(context, authMessage);
              }
              context.goNamed('home');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const SizedBox(height: 32),
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.2,
          child: Hero(tag: 'logo_animation', child: _buildLottieAnimation()),
        ),
        const SizedBox(height: 32),
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: _buildRegisterForm(context),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: MediaQuery.of(context).size.height * 0.07),
            SizedBox(
              // 限制动画高度，避免在小屏上占据过多空间
              height: MediaQuery.of(context).size.height * 0.2,
              child: _buildLottieAnimation(),
            ),
            _buildRegisterForm(context),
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

  Widget _buildRegisterForm(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * 0.02),
        BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthAuthenticatedAfterRegisterState) {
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
              return _buildRegisterFields(context);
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

  Widget _buildRegisterFields(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final registerFormState = context.watch<AuthRegisterFormBloc>().state;
    final isPasswordObscured = registerFormState.isPasswordObscured;
    final isConfirmPasswordObscured =
        registerFormState.isConfirmPasswordObscured;

    final displayUsernameError = registerFormState.username.displayError;
    final displayUsernameErrorMessage = displayUsernameError is AppError
        ? getTranslatedMessage(
            context,
            ErrorMessage(displayUsernameError.messageKey),
          )
        : null;
    final displayPasswordError = registerFormState.password.displayError;
    final displayPasswordErrorMessage = displayPasswordError is AppError
        ? getTranslatedMessage(
            context,
            ErrorMessage(displayPasswordError.messageKey),
          )
        : null;
    final displayConfirmPasswordError =
        registerFormState.confirmedPassword.displayError;
    final displayConfirmPasswordErrorMessage =
        displayConfirmPasswordError is AppError
        ? getTranslatedMessage(
            context,
            ErrorMessage(displayConfirmPasswordError.messageKey),
          )
        : null;

    void triggerRegister() {
      context.read<AuthBloc>().add(
        AuthRegisterEvent(
          username: _usernameController.text,
          password: _passwordController.text,
          platform: deviceInfoService.deviceInfo.platform.name,
          deviceName: deviceInfoService.deviceInfo.deviceName,
        ),
      );
    }

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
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
                AppLocalizations.of(context)!.register,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _usernameController,
                label: l10n.username,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                onChanged: (username) => context
                    .read<AuthRegisterFormBloc>()
                    .add(RegisterFormUsernameChangedEvent(username)),
                errorText: displayUsernameErrorMessage,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _passwordController,
                label: l10n.password,
                obscureText: isPasswordObscured,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                onChanged: (password) => context
                    .read<AuthRegisterFormBloc>()
                    .add(RegisterFormPasswordChangedEvent(password)),
                errorText: displayPasswordErrorMessage,
                suffixIcon: IconButton(
                  icon: Icon(
                    isPasswordObscured
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                  onPressed: () {
                    context.read<AuthRegisterFormBloc>().add(
                      RegisterFormPasswordVisibilityToggledEvent(),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _confirmPasswordController,
                label: l10n.confirmPassword,
                obscureText: isConfirmPasswordObscured,
                onChanged: (password) => context
                    .read<AuthRegisterFormBloc>()
                    .add(RegisterFormConfirmPasswordChangedEvent(password)),
                autovalidateMode: AutovalidateMode.onUserInteraction,
                errorText: displayConfirmPasswordErrorMessage,
                suffixIcon: IconButton(
                  icon: Icon(
                    isConfirmPasswordObscured
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                  onPressed: () {
                    context.read<AuthRegisterFormBloc>().add(
                      RegisterFormConfirmPasswordVisibilityToggledEvent(),
                    );
                  },
                ),
                onFieldSubmitted: (_) {
                  if (registerFormState.isValid) {
                    triggerRegister();
                  }
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: registerFormState.isValid ? triggerRegister : null,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                ),
                child: Text(l10n.register),
              ),
              const SizedBox(height: 24),
              Center(child: _buildBottomLink(context)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBottomLink(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => context.goNamed('login'),
        child: Text(
          AppLocalizations.of(context)!.alreadyAnAccountLogin,
          style: TextStyle(
            color: Theme.of(context).colorScheme.primary,
            decoration: TextDecoration.underline,
            decorationColor: Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
    );
  }
}
