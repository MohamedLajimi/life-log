import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:life_log/core/services/auth_service.dart';
import 'package:life_log/domain/repositories/settings_repository.dart';
import 'app_lock_state.dart';

class AppLockCubit extends Cubit<AppLockState> {
  final AuthService _authService;
  final SettingsRepository _settingsRepo;

  AppLockCubit({
    required AuthService authService,
    required SettingsRepository settingsRepo,
  }) : _authService = authService,
       _settingsRepo = settingsRepo,
       super(const AppLockState());

  void initialCheck() async {
    final settingsResult = await _settingsRepo.get();
    settingsResult.fold((_) {}, (settings) {
      if (settings.isBiometricEnabled) {
        emit(state.copyWith(isLocked: true));
        authenticate();
      }
    });
  }

  void lockApp() async {
    final settingsResult = await _settingsRepo.get();
    settingsResult.fold((_) {}, (settings) {
      if (settings.isBiometricEnabled && !state.isLocked) {
        emit(state.copyWith(isLocked: true, clearError: true));
      }
    });
  }

  Future<void> authenticate() async {
    if (state.isAuthenticating || !state.isLocked) return;

    emit(state.copyWith(isAuthenticating: true, clearError: true));

    final (isSuccess, errorMessage) = await _authService.authenticate();

    if (isSuccess) {
      emit(
        state.copyWith(
          isAuthenticating: false,
          isLocked: false,
          clearError: true,
        ),
      );
    } else {
      emit(state.copyWith(isAuthenticating: false, errorMessage: errorMessage));
    }
  }

  Future<bool> authenticateWithPin(String pin) async {
    final settingsResult = await _settingsRepo.get();
    return settingsResult.fold((_) => false, (settings) {
      if (settings.pinHash == null) return false;
      final isCorrect = _authService.verifyPin(pin, settings.pinHash!);
      if (isCorrect) {
        emit(
          state.copyWith(
            isAuthenticating: false,
            isLocked: false,
            clearError: true,
          ),
        );
      }
      return isCorrect;
    });
  }

  /// Check if a PIN is configured.
  Future<bool> hasPinConfigured() async {
    final settingsResult = await _settingsRepo.get();
    return settingsResult.fold(
      (_) => false,
      (settings) => settings.pinHash != null,
    );
  }

  void resetError() {
    emit(state.copyWith(clearError: true));
  }
}
