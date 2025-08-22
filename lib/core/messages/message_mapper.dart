import 'package:flutter/material.dart';
import 'package:mini_mall_frontend/core/messages/message.dart';
import 'package:mini_mall_frontend/l10n/app_localizations.dart';

String getTranslatedMessage(BuildContext context, Message message) {
  final localizations = AppLocalizations.of(context)!;

  if (message is ErrorMessage) {
    switch (message.messageKey) {
      case 'unknown_error':
        return localizations.unknownError;
      case 'unauthorizedError':
        return localizations.unauthorizedError;
      case 'invalidUsernameOrPasswordError':
        return localizations.invalidUsernameOrPasswordError;
      case 'userAlreadyExistingError':
        return localizations.userAlreadyExistingError;
      case 'passwordDoNotMatchError':
        return localizations.passwordDoNotMatchError;
      case 'passwordTooShortError':
        return localizations.passwordTooShortError;
      case 'passwordNotComplexEnough':
        return localizations.passwordNotComplexEnough;
      case 'usernameWrongSizeError':
        return localizations.usernameWrongSizeError;
      case 'usernameNotRespectingRulesError':
        return localizations.usernameNotRespectingRulesError;
      default:
        return localizations.defaultError;
    }
  } else if (message is SuccessMessage) {
    switch (message.messageKey) {
      case 'registerSuccessful':
        return localizations.registerSuccessful;
      case 'loginSuccessful':
        return localizations.loginSuccessful;
      case 'logoutSuccessful':
        return localizations.logoutSuccessful;
      case 'profileUpdateSuccessful':
        return localizations.profileUpdateSuccessful;
      default:
        return localizations.defaultError;
    }
  } else if (message is InfoMessage) {
    switch (message.messageKey) {
      case 'recoveryCodesCopied':
        return localizations.recoveryCodesCopied;
      default:
        return localizations.defaultError;
    }
  } else {
    return localizations.defaultError;
  }
}
