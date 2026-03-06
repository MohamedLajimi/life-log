sealed class Failure {
  final String message;
  final Object? error;
  const Failure(this.message, [this.error]);

  @override
  String toString() => 'Failure($runtimeType: $message)';
}

class DatabaseFailure extends Failure {
  const DatabaseFailure(super.message, [super.error]);
}

class BiometricFailure extends Failure {
  final BiometricErrorType type;
  const BiometricFailure(super.message, this.type, [super.error]);
}

enum BiometricErrorType {
  notAvailable,
  notEnrolled,
  lockedOut,
  cancelled,
  platformError,
}

class NotificationFailure extends Failure {
  const NotificationFailure(super.message, [super.error]);
}

class ExportFailure extends Failure {
  const ExportFailure(super.message, [super.error]);
}

class ComputationFailure extends Failure {
  const ComputationFailure(super.message, [super.error]);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message, [super.error]);
}
