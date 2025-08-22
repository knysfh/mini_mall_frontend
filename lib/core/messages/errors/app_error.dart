abstract class AppError implements Exception {
  final String messageKey;

  AppError({this.messageKey = 'defaultError'});
}

abstract class DataError extends AppError {
  DataError({super.messageKey = 'defaultDataError'});
}

abstract class DomainError extends AppError {
  DomainError({super.messageKey = 'defaultDomainError'});
}

// Data Error
class ParsingError extends DataError {
  ParsingError() : super(messageKey: 'parsingDataError');
}

class InternalServerDataError extends DataError {
  InternalServerDataError() : super(messageKey: 'internalServerDataError');
}

class UnknownDataError extends DataError {
  UnknownDataError() : super(messageKey: 'unknownDataError');
}

// Domain Error
class UnknownDomainError extends DomainError {
  UnknownDomainError() : super(messageKey: 'unknownDomainError');
}

class InvalidRequestDomainError extends DomainError {
  InvalidRequestDomainError() : super(messageKey: 'invalidRequestDomainError');
}

class InvalidResponseDomainError extends DomainError {
  InvalidResponseDomainError()
    : super(messageKey: 'invalidResponseDomainError');
}

class ForbiddenDomainError extends DomainError {
  ForbiddenDomainError() : super(messageKey: 'forbiddenDomainError');
}

class UnauthorizedDomainError extends DomainError {
  UnauthorizedDomainError() : super(messageKey: 'unauthorizedDomainError');
}
