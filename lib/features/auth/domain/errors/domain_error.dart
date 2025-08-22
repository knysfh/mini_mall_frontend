import 'package:mini_mall_frontend/core/messages/errors/app_error.dart';

class ShouldLogoutError extends DomainError {
  ShouldLogoutError({super.messageKey = 'defaultShouldLogoutError'});
}

class AuthRefreshTokenExpiredDomainError extends ShouldLogoutError {
  AuthRefreshTokenExpiredDomainError()
    : super(messageKey: 'refreshTokenExpiredError');
}

class AuthInvalidRefreshTokenDomainError extends ShouldLogoutError {
  AuthInvalidRefreshTokenDomainError()
    : super(messageKey: 'invalidRefreshTokenError');
}

class AuthRefreshTokenNotFoundDomainError extends ShouldLogoutError {
  AuthRefreshTokenNotFoundDomainError()
    : super(messageKey: 'refreshTokenNotFoundError');
}

class AuthInvalidUsernameOrCodeOrRecoveryCodeDomainError extends DomainError {
  AuthInvalidUsernameOrCodeOrRecoveryCodeDomainError()
    : super(messageKey: 'invalidUsernameOrCodeOrRecoveryCodeError');
}

class AuthTwoFactorAuthenticationNotEnabledDomainError extends DomainError {
  AuthTwoFactorAuthenticationNotEnabledDomainError()
    : super(messageKey: 'twoFactorAuthenticationNotEnabledError');
}

class AuthInvalidUsernameOrRecoveryCodeDomainError extends DomainError {
  AuthInvalidUsernameOrRecoveryCodeDomainError()
    : super(messageKey: 'invalidUsernameOrRecoveryCodeError');
}

class AuthInvalidUsernameOrPasswordOrRecoveryCodeDomainError
    extends DomainError {
  AuthInvalidUsernameOrPasswordOrRecoveryCodeDomainError()
    : super(messageKey: 'invalidUsernameOrPasswordOrRecoveryCodeError');
}

class AuthUserNotFoundDomainError extends DomainError {
  AuthUserNotFoundDomainError() : super(messageKey: 'userNotFoundError');
}

class AuthInvalidOneTimePasswordDomainError extends DomainError {
  AuthInvalidOneTimePasswordDomainError()
    : super(messageKey: 'invalidOneTimePasswordError');
}

class AuthInvalidUsernameOrPasswordDomainError extends DomainError {
  AuthInvalidUsernameOrPasswordDomainError()
    : super(messageKey: 'invalidUsernameOrPasswordError');
}

class AuthPasswordMustBeChangedDomainError extends DomainError {
  AuthPasswordMustBeChangedDomainError()
    : super(messageKey: 'passwordMustBeChangedError');
}

class AuthUserAlreadyExistingDomainError extends DomainError {
  AuthUserAlreadyExistingDomainError()
    : super(messageKey: 'userAlreadyExistingError');
}

class AuthPasswordTooShortDomainError extends DomainError {
  AuthPasswordTooShortDomainError()
    : super(messageKey: 'passwordTooShortError');
}

class AuthPasswordNotComplexEnoughDomainError extends DomainError {
  AuthPasswordNotComplexEnoughDomainError()
    : super(messageKey: 'passwordNotComplexEnough');
}

class AuthUsernameWrongSizeDomainError extends DomainError {
  AuthUsernameWrongSizeDomainError()
    : super(messageKey: 'usernameWrongSizeError');
}

class AuthUsernameNotRespectingRulesDomainError extends DomainError {
  AuthUsernameNotRespectingRulesDomainError()
    : super(messageKey: 'usernameNotRespectingRulesError');
}

class AuthPasswordsDoNotMatchDomainError extends DomainError {
  AuthPasswordsDoNotMatchDomainError()
    : super(messageKey: 'passwordDoNotMatchError');
}
