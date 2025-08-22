import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:mini_mall_frontend/core/validators/confirmed_password.dart';
import 'package:mini_mall_frontend/core/validators/password.dart';
import 'package:mini_mall_frontend/core/validators/username.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/register_validation/register_validation_event.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/register_validation/register_validation_state.dart';

class AuthRegisterFormBloc extends Bloc<RegisterFormEvent, RegisterFormState> {
  AuthRegisterFormBloc() : super(const RegisterFormState()) {
    on<RegisterFormUsernameChangedEvent>(_usernameChanged);
    on<RegisterFormPasswordChangedEvent>(_passwordChanged);
    on<RegisterFormConfirmPasswordChangedEvent>(_confirmPasswordChanged);
    on<RegisterFormPasswordVisibilityToggledEvent>(_passwordVisibilityToggled);
    on<RegisterFormConfirmPasswordVisibilityToggledEvent>(
      _confirmPasswordVisibilityToggled,
    );
  }

  bool _isFormPopulated(List<FormzInput> inputs) {
    return inputs.every((input) => input.value.isNotEmpty);
  }

  Future<void> _usernameChanged(
    RegisterFormUsernameChangedEvent event,
    Emitter emit,
  ) async {
    final username = Username.dirty(event.username);
    final inputs = [username, state.password, state.confirmedPassword];
    emit(
      state.copyWith(
        username: username,
        isValid: Formz.validate(inputs) && _isFormPopulated(inputs),
      ),
    );
  }

  Future<void> _passwordChanged(
    RegisterFormPasswordChangedEvent event,
    Emitter emit,
  ) async {
    final password = Password.dirty(event.password);
    final confirmedPassword = ConfirmedPassword.dirty(
      originalPassword: password.value,
      value: state.confirmedPassword.value,
    );
    final inputs = [state.username, password, confirmedPassword];

    emit(
      state.copyWith(
        password: password,
        confirmedPassword: confirmedPassword,
        isValid: Formz.validate(inputs) && _isFormPopulated(inputs),
      ),
    );
  }

  Future<void> _confirmPasswordChanged(
    RegisterFormConfirmPasswordChangedEvent event,
    Emitter<RegisterFormState> emit,
  ) async {
    final confirmedPassword = ConfirmedPassword.dirty(
      originalPassword: state.password.value,
      value: event.confirmPassword,
    );
    final inputs = [state.username, state.password, confirmedPassword];

    emit(
      state.copyWith(
        confirmedPassword: confirmedPassword,
        isValid: Formz.validate(inputs) && _isFormPopulated(inputs),
      ),
    );
  }

  Future<void> _passwordVisibilityToggled(
    RegisterFormPasswordVisibilityToggledEvent event,
    Emitter<RegisterFormState> emit,
  ) async {
    emit(state.copyWith(isPasswordObscured: !state.isPasswordObscured));
  }

  Future<void> _confirmPasswordVisibilityToggled(
    RegisterFormConfirmPasswordVisibilityToggledEvent event,
    Emitter<RegisterFormState> emit,
  ) async {
    emit(
      state.copyWith(
        isConfirmPasswordObscured: !state.isConfirmPasswordObscured,
      ),
    );
  }
}
