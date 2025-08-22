import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:mini_mall_frontend/core/messages/message.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_bloc.dart';
import 'package:mini_mall_frontend/features/auth/presentation/blocs/auth/auth_state.dart';
import 'package:mini_mall_frontend/features/profile/domain/entities/profile.dart';
import 'package:mini_mall_frontend/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:mini_mall_frontend/features/profile/presentation/blocs/profile_events.dart';
import 'package:mini_mall_frontend/features/profile/presentation/blocs/profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvents, ProfileState> {
  final AuthBloc authBloc;
  late StreamSubscription authBlocSubscription;
  final GetProfileUsecase getProfileUsecase =
      GetIt.instance<GetProfileUsecase>();

  ProfileBloc({required this.authBloc})
    : super(ProfileAuthenticated(profile: Profile.initial())) {
    authBlocSubscription = authBloc.stream.listen((authState) {
      if (authState is AuthAuthenticatedState) {
        add(ProfileInitializeEvent());
      } else if (authState is AuthUnauthenticatedState) {
        add(ProfileLogoutEvent());
      }
    });

    on<ProfileInitializeEvent>(_initialize);
    on<ProfileLogoutEvent>(_logout);
    on<ProfileUpdateThemeEvent>(_updateTheme);
    on<ProfileUpdateLocaleEvent>(_updateLocale);
  }

  Future<void> _initialize(
    ProfileInitializeEvent event,
    Emitter<ProfileState> emit,
  ) async {
    if (authBloc.state is! AuthAuthenticatedState) {
      return;
    }

    final result = await getProfileUsecase.call();

    result.fold(
      (error) {
        emit(
          ProfileAuthenticated(
            profile: state.profile,
            message: ErrorMessage(error.messageKey),
          ),
        );
      },
      (profile) {
        emit(ProfileAuthenticated(profile: profile));
      },
    );
  }

  Future<void> _logout(
    ProfileLogoutEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileAuthenticated(profile: Profile.initial()));
  }

  // todo: Complete the post case
  Future<void> _updateTheme(
    ProfileUpdateThemeEvent event,
    Emitter<ProfileState> emit,
  ) async {
    final newProfile = Profile(
      theme: event.theme,
      locale: state.profile.locale,
    );

    emit(
      ProfileAuthenticated(
        profile: newProfile,
        message: SuccessMessage('profileUpdateSuccessful'),
      ),
    );

    // final result = await postProfileUsecase.call(profile);

    // result.fold((error) {
    //   if (error is ShouldLogoutError) {
    //     authBloc.add(AuthLogoutEvent(message: ErrorMessage(error.messageKey)));
    //   } else {
    //     emit(ProfileAuthenticated(
    //       profile: currentState.profile,
    //       message: ErrorMessage(error.messageKey),
    //     ));
    //   }
    // },
    //     (profile) => emit(ProfileAuthenticated(
    //         profile: profile,
    //         message: SuccessMessage('profileUpdateSuccessful'))
    //         ));
  }

  Future<void> _updateLocale(
    ProfileUpdateLocaleEvent event,
    Emitter<ProfileState> emit,
  ) async {
    final newProfile = Profile(
      theme: state.profile.theme,
      locale: event.locale,
    );

    emit(
      ProfileAuthenticated(
        profile: newProfile,
        message: SuccessMessage('profileUpdateSuccessful'),
      ),
    );

    // final result = await postProfileUsecase.call(profile);

    // result.fold((error) {
    //   if (error is ShouldLogoutError) {
    //     authBloc.add(AuthLogoutEvent(message: ErrorMessage(error.messageKey)));
    //   } else {
    //     emit(ProfileAuthenticated(
    //       profile: currentState.profile,
    //       message: ErrorMessage(error.messageKey),
    //     ));
    //   }
    // },
    //     (profile) => emit(ProfileAuthenticated(
    //         profile: profile,
    //         message: SuccessMessage('profileUpdateSuccessful'))));
  }
}
