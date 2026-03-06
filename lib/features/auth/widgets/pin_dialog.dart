import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/custom_text_field.dart';

class PinDialog extends StatefulWidget {
  final bool isSetup;

  const PinDialog({super.key, this.isSetup = false});

  static Future<String?> show(BuildContext context, {bool isSetup = false}) {
    return showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (_) => PinDialog(isSetup: isSetup),
    );
  }

  @override
  State<PinDialog> createState() => _PinDialogState();
}

class _PinDialogState extends State<PinDialog> {
  final _pinController = TextEditingController();
  final _confirmController = TextEditingController();
  final _pinFocus = FocusNode();
  final _confirmFocus = FocusNode();

  String? _errorText;
  bool _isConfirmStep = false;

  @override
  void initState() {
    super.initState();
    _pinFocus.requestFocus();
  }

  @override
  void dispose() {
    _pinController.dispose();
    _confirmController.dispose();
    _pinFocus.dispose();
    _confirmFocus.dispose();
    super.dispose();
  }

  void _submit() {
    final pin = _pinController.text.trim();

    if (pin.length != 4) {
      setState(() => _errorText = 'errors.pin_four_digits'.tr());
      return;
    }

    if (widget.isSetup) {
      if (!_isConfirmStep) {
        setState(() {
          _isConfirmStep = true;
          _errorText = null;
        });
        _confirmFocus.requestFocus();
        return;
      }

      final confirm = _confirmController.text.trim();
      if (pin != confirm) {
        setState(() => _errorText = 'errors.pin_validation'.tr());
        _confirmController.clear();
        _confirmFocus.requestFocus();
        return;
      }
    }

    context.pop(pin);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: context.colorScheme.surfaceContainerHighest,
      shape: RoundedSuperellipseBorder(
        borderRadius: .circular(AppDimens.radiusXl),
        side: BorderSide(color: context.colorScheme.outlineVariant, width: 0.5),
      ),
      child: Padding(
        padding: const .fromLTRB(
          AppDimens.xxl,
          AppDimens.xxl,
          AppDimens.xxl,
          AppDimens.lg,
        ),
        child: Column(
          mainAxisSize: .min,
          children: [
            Text(
              widget.isSetup
                  ? (_isConfirmStep
                        ? 'settings.confirm_pin'.tr()
                        : 'settings.set_pin'.tr())
                  : 'settings.enter_pin'.tr(),
              textAlign: .center,
              style: context.textTheme.titleLarge?.copyWith(
                fontWeight: .w700,
                color: context.colorScheme.onSurface,
                letterSpacing: 0.5,
              ),
            ),
            if (widget.isSetup) ...[
              const SizedBox(height: AppDimens.lg),
              Text(
                'settings.pin_description'.tr(),
                textAlign: .center,
                style: context.textTheme.bodySmall,
              ),
            ],
            const SizedBox(height: AppDimens.xl),
            if (!_isConfirmStep || !widget.isSetup)
              _buildPinField(
                controller: _pinController,
                focusNode: _pinFocus,
                label: 'settings.enter_pin'.tr(),
                onSubmitted: (_) =>
                    widget.isSetup && !_isConfirmStep ? _submit() : _submit(),
              ),
            if (_isConfirmStep && widget.isSetup) ...[
              _buildPinField(
                controller: _confirmController,
                focusNode: _confirmFocus,
                label: 'settings.confirm_pin'.tr(),
                onSubmitted: (_) => _submit(),
              ),
            ],
            if (_errorText != null) ...[
              const SizedBox(height: AppDimens.sm),
              Text(
                _errorText!,
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.error,
                ),
              ),
            ],
            const SizedBox(height: AppDimens.xl),
            Divider(color: context.colorScheme.outlineVariant, thickness: 0.5),
            IntrinsicHeight(
              child: Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => context.pop(),
                      child: Text(
                        'cancel'.tr(),
                        style: context.textTheme.labelLarge?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                          fontWeight: .w500,
                        ),
                      ),
                    ),
                  ),
                  VerticalDivider(
                    color: context.colorScheme.outlineVariant,
                    thickness: 0.5,
                    indent: 0,
                    endIndent: AppDimens.sm,
                  ),
                  Expanded(
                    child: TextButton(
                      onPressed: _submit,
                      child: Text(
                        'confirm'.tr(),
                        style: context.textTheme.labelLarge?.copyWith(
                          color: context.colorScheme.primary,
                          fontWeight: .w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPinField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String label,
    required ValueChanged<String> onSubmitted,
  }) {
    return CustomTextField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: TextInputType.number,
      maxLength: 4,
      obscureText: true,
      textAlign: .center,
      style: context.textTheme.headlineSmall?.copyWith(
        letterSpacing: 12,
        fontWeight: .w700,
      ),
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      onSubmitted: onSubmitted,
    );
  }
}
