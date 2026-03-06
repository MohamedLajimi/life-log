import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';

class CustomIconButton extends StatelessWidget {
  final IconData icon;
  final Color? background;
  final Color? foreground;
  final VoidCallback? onPressed;
  final double? size;

  const CustomIconButton({
    super.key,
    this.onPressed,
    required this.icon,
    this.background,
    this.foreground,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton.filledTonal(
      disabledColor: Colors.transparent,
      style: IconButton.styleFrom(
        iconSize: size,
        backgroundColor:
            background ?? context.colorScheme.surfaceContainerHighest,
        foregroundColor: foreground ?? context.colorScheme.onSurface,
        shape: RoundedSuperellipseBorder(
          borderRadius: .circular(AppDimens.radiusMd),
          side: BorderSide(
            color: foreground ?? context.colorScheme.outlineVariant,
          ),
        ),
      ),
      padding: const .all(AppDimens.sm),
      onPressed: onPressed ?? () => context.pop(),
      icon: Icon(icon, size: AppDimens.xxl),
    );
  }
}
