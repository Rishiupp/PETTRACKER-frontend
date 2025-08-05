abstract class Failure {
  final String message;
  final dynamic error;

  const Failure({required this.message, this.error});
}

class ServerFailure extends Failure {
  const ServerFailure({required String message, dynamic error})
      : super(message: message, error: error);
}

class CacheFailure extends Failure {
  const CacheFailure({required String message, dynamic error})
      : super(message: message, error: error);
}

class NetworkFailure extends Failure {
  const NetworkFailure({required String message, dynamic error})
      : super(message: message, error: error);
}

class ValidationFailure extends Failure {
  final Map<String, dynamic>? errors;

  const ValidationFailure({
    required String message,
    this.errors,
    dynamic error,
  }) : super(message: message, error: error);
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({required String message, dynamic error})
      : super(message: message, error: error);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure({required String message, dynamic error})
      : super(message: message, error: error);
}

class UnknownFailure extends Failure {
  const UnknownFailure({required String message, dynamic error})
      : super(message: message, error: error);
}