import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';

Future<void> showAppDialog({
  required BuildContext context,
  IconData? icon,
  Color? iconColor,
  required String title,
  required String message,
  required String cancelLabel,
  required String confirmLabel,
  bool isDestructive = false,
  required VoidCallback onConfirm,
}) {
  return showDialog(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.5),
    builder: (ctx) => Dialog(
      backgroundColor: ctx.colorScheme.surfaceContainerHighest,
      shape: RoundedRectangleBorder(
        borderRadius: .circular(AppDimens.radiusXl),
        side: BorderSide(color: ctx.colorScheme.outlineVariant, width: 0.5),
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
            if (icon != null) ...[
              Icon(icon, size: 32, color: iconColor ?? Colors.white),
              const SizedBox(height: AppDimens.xl),
            ],
            Text(
              title,
              textAlign: .center,
              style: ctx.textTheme.titleLarge?.copyWith(
                fontWeight: .w700,
                color: ctx.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: AppDimens.lg),
            Text(
              message,
              textAlign: .center,
              style: ctx.textTheme.bodyMedium?.copyWith(
                color: ctx.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppDimens.xl),
            Divider(color: ctx.colorScheme.outlineVariant, thickness: 0.5),
            IntrinsicHeight(
              child: Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => ctx.pop(),
                      child: Text(
                        cancelLabel,
                        style: ctx.textTheme.labelLarge?.copyWith(
                          color: ctx.colorScheme.onSurfaceVariant,
                          fontWeight: .w500,
                        ),
                      ),
                    ),
                  ),
                  VerticalDivider(
                    color: ctx.colorScheme.outlineVariant,
                    thickness: 0.5,
                    indent: 0,
                    endIndent: AppDimens.sm,
                  ),
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        ctx.pop();
                        onConfirm();
                      },
                      child: Text(
                        confirmLabel,
                        style: ctx.textTheme.labelLarge?.copyWith(
                          color: isDestructive
                              ? ctx.colorScheme.error
                              : ctx.colorScheme.primary,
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
    ),
  );
}
