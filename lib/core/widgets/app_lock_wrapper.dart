import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'dart:ui' as ui;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/app_snackbar.dart';
import 'package:life_log/features/auth/cubit/app_lock_cubit.dart';
import 'package:life_log/features/auth/cubit/app_lock_state.dart';
import 'package:life_log/features/auth/widgets/pin_dialog.dart';

class AppLockWrapper extends StatefulWidget {
  final Widget child;

  const AppLockWrapper({super.key, required this.child});

  @override
  State<AppLockWrapper> createState() => _AppLockWrapperState();
}

class _AppLockWrapperState extends State<AppLockWrapper>
    with WidgetsBindingObserver {
  late final AppLockCubit _appLockCubit;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _appLockCubit = context.read<AppLockCubit>()..initialCheck();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      _appLockCubit.lockApp();
    } else if (state == AppLifecycleState.resumed) {
      if (_appLockCubit.state.isLocked &&
          !_appLockCubit.state.isAuthenticating) {
        _appLockCubit.authenticate();
      }
    }
  }

  Future<void> _usePinFallback() async {
    final pin = await PinDialog.show(context);
    if (pin == null || !mounted) return;

    final success = await _appLockCubit.authenticateWithPin(pin);
    if (!success && mounted) {
      AppSnackbar.show(
        context,
        message: 'settings.pin_incorrect'.tr(),
        type: SnackBarType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppLockCubit, AppLockState>(
      builder: (context, state) {
        return Directionality(
          textDirection: ui.TextDirection.ltr,
          child: Stack(
            children: [
              widget.child,
              if (state.isLocked) ...[
                Positioned.fill(
                  child: BackdropFilter(
                    filter: ui.ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                    child: const SizedBox.expand(),
                  ),
                ),
                Positioned.fill(
                  child: Material(
                    type: .transparency,
                    child: SafeArea(
                      child: GestureDetector(
                        behavior: .opaque,
                        onTap: () => _appLockCubit.authenticate(),
                        child: Padding(
                          padding: AppDimens.pageWithTop,
                          child: Column(
                            mainAxisAlignment: .start,
                            children: [
                              Icon(
                                CupertinoIcons.hand_raised_fill,
                                size: 64,
                                color: context.colorScheme.primary,
                              ),
                              const SizedBox(height: AppDimens.xxl),
                              Text(
                                'auth.unlock_welcome'.tr(),
                                style: context.textTheme.headlineSmall
                                    ?.copyWith(
                                      fontFamily: 'PlusJakartaSans',
                                      fontWeight: FontWeight.bold,
                                      color: context.colorScheme.onSurface,
                                    ),
                              ),
                              const SizedBox(height: AppDimens.sm),
                              Text(
                                'auth.biometric_reason'.tr(),
                                textAlign: TextAlign.center,
                                style: context.textTheme.bodyMedium?.copyWith(
                                  fontFamily: 'PlusJakartaSans',
                                  color: context.colorScheme.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: AppDimens.xl),
                              FutureBuilder<bool>(
                                future: _appLockCubit.hasPinConfigured(),
                                builder: (context, snapshot) {
                                  if (snapshot.data != true) {
                                    return const SizedBox.shrink();
                                  }
                                  return TextButton.icon(
                                    onPressed: _usePinFallback,
                                    icon: const Icon(
                                      CupertinoIcons.lock,
                                      size: 16,
                                    ),
                                    label: Text('settings.use_pin'.tr()),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
