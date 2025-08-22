import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:mini_mall_frontend/core/messages/message.dart';
import 'package:mini_mall_frontend/features/auth/data/storage/token_storage.dart';
import 'package:mini_mall_frontend/features/auth/domain/usecases/login_usecase.dart';
import 'package:mini_mall_frontend/features/auth/domain/usecases/register_usecase.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_event.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final RegisterUsecase registerUseCase = GetIt.instance<RegisterUsecase>();
  final LoginUseCase loginUseCase = GetIt.instance<LoginUseCase>();

  AuthBloc() : super(AuthLoadingState()) {
    on<AuthInitializeEvent>(_initialize);
    on<AuthRegisterEvent>(_register);
    on<AuthLoginEvent>(_login);
    on<AuthLogoutEvent>(_logout);
    on<AuthSessionExpiredEvent>(_onSessionExpired);
    on<AuthLoginAnimationCompletedEvent>(_onLoginAnimationCompleted);
  }

  Future<void> _initialize(
    AuthInitializeEvent event,
    Emitter<AuthState> emit,
  ) async {
    final result = await TokenStorage().getAccessToken();

    if (result == null) {
      emit(const AuthUnauthenticatedState());
    } else {
      emit(const AuthAuthenticatedAfterLoginState());
    }
  }

  void _register(AuthRegisterEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoadingState());

    final result = await registerUseCase.call(
      event.username,
      event.password,
      event.platform,
      event.deviceName,
    );

    result.fold(
      (error) => emit(
        AuthUnauthenticatedState(message: ErrorMessage(error.messageKey)),
      ),
      (userToken) => emit(
        AuthAuthenticatedAfterRegisterState(
          message: SuccessMessage("registerSuccessful"),
        ),
      ),
    );
  }

  void _login(AuthLoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoadingState());

    final result = await loginUseCase.call(
      event.username,
      event.password,
      event.platform,
      event.deviceName,
    );

    result.fold(
      (error) => emit(
        AuthUnauthenticatedState(message: ErrorMessage(error.messageKey)),
      ),
      (userToken) => emit(
        AuthLoginAnimationState(message: SuccessMessage("loginSuccessful")),
      ),
    );
  }

  void _logout(AuthLogoutEvent event, Emitter<AuthState> emit) async {
    await TokenStorage().deleteTokens();

    if (event.message == null) {
      emit(
        AuthUnauthenticatedState(message: SuccessMessage('logoutSuccessful')),
      );
    } else {
      emit(AuthUnauthenticatedState(message: event.message));
    }
  }

  Future<void> _onSessionExpired(
    AuthSessionExpiredEvent event,
    Emitter<AuthState> emit,
  ) async {
    await TokenStorage().deleteTokens();
    emit(AuthUnauthenticatedState(message: ErrorMessage("sessionExpired")));
  }

  void _onLoginAnimationCompleted(
    AuthLoginAnimationCompletedEvent event,
    Emitter<AuthState> emit,
  ) {
    emit(const AuthAuthenticatedAfterLoginState());
  }
}
