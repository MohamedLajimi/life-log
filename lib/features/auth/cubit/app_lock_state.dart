import 'package:equatable/equatable.dart';

class AppLockState extends Equatable {
  final bool isLocked;
  final bool isAuthenticating;
  final String? errorMessage;

  const AppLockState({
    this.isLocked = false,
    this.isAuthenticating = false,
    this.errorMessage,
  });

  AppLockState copyWith({
    bool? isLocked,
    bool? isAuthenticating,
    String? errorMessage,
    bool clearError = false,
  }) {
    return AppLockState(
      isLocked: isLocked ?? this.isLocked,
      isAuthenticating: isAuthenticating ?? this.isAuthenticating,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [isLocked, isAuthenticating, errorMessage];
}
